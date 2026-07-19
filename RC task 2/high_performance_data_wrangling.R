############################################################
# High-Performance In-Memory Data Wrangling
# Week 2 Project
#
# Student Name :
# Register Number :
############################################################

rm(list = ls())
cat("\014")

# Install package if not available
if(!require(data.table)){
  install.packages("data.table")
}

library(data.table)

# Create Output folder
if(!dir.exists("Output")){
  dir.create("Output")
}


############################################################
# Part 1 : Generate Dataset
############################################################

set.seed(123)

n <- 500000

sales_data <- data.table(
  
  TransactionID = 1:n,
  
  CustomerID = sample(
    paste0("CUST",10000:99999),
    n,
    replace = TRUE
  ),
  
  CustomerName = sample(
    c("Arun","Madhumidha","Kavin","Priya","Rahul"),
    n,
    replace = TRUE
  ),
  
  Gender = sample(
    c("Male","Female"),
    n,
    replace = TRUE
  ),
  
  Age = sample(
    18:60,
    n,
    replace = TRUE
  ),
  
  ProductID = sample(
    paste0("PROD",100:999),
    n,
    replace = TRUE
  ),
  
  ProductName = sample(
    c("Laptop","Mobile","Tablet","Watch","Keyboard"),
    n,
    replace = TRUE
  ),
  
  Category = sample(
    c("Electronics","Accessories","Mobile"),
    n,
    replace = TRUE
  ),
  
  Quantity = sample(
    1:10,
    n,
    replace = TRUE
  ),
  
  UnitPrice = round(
    runif(n,500,50000),
    2
  ),
  
  Discount = sample(
    c(5,10,15,20),
    n,
    replace = TRUE
  ),
  
  GST = sample(
    c(5,12,18),
    n,
    replace = TRUE
  ),
  
  PaymentMethod = sample(
    c("Cash","Card","UPI","Net Banking"),
    n,
    replace = TRUE
  ),
  
  City = sample(
    c("Chennai","Madurai","Coimbatore","Trichy"),
    n,
    replace = TRUE
  ),
  
  State = "Tamil Nadu",
  
  OrderDate = sample(
    seq(as.Date("2025-01-01"),
        as.Date("2025-12-31"),
        by="day"),
    n,
    replace=TRUE
  ),
  
  SalesPerson = sample(
    c("John","David","Kumar"),
    n,
    replace=TRUE
  )
)


fwrite(
  sales_data,
  "sales_transactions.csv"
)


print(head(sales_data,10))
print(tail(sales_data,10))

print(dim(sales_data))
str(sales_data)



############################################################
# Part 2 : Import Dataset
############################################################

data <- fread(
  "sales_transactions.csv"
)


head(data)
tail(data)

names(data)



############################################################
# Part 3 : Explore Dataset
############################################################


summary(data)

# Missing Values

colSums(is.na(data))


# Duplicate Records

sum(duplicated(data))


# Unique Values

unique_customers <- uniqueN(data$CustomerID)

unique_products <- uniqueN(data$ProductID)

unique_cities <- uniqueN(data$City)


print(unique_customers)
print(unique_products)
print(unique_cities)



############################################################
# Part 4 : Data Cleaning
############################################################


# Remove duplicates

data <- unique(data)


# Rename column

setnames(
  data,
  "UnitPrice",
  "Price"
)


# Convert datatype

data[,OrderDate := as.Date(OrderDate)]



############################################################
# Part 5 : Data Manipulation
############################################################


# Single Column

data[,CustomerName]


# Multiple Columns

data[,.(CustomerID,ProductName,Price)]


# Filter

data[Price > 20000]


data[Quantity > 5 & Discount >=10]


# Sorting

setorder(
  data,
  Price
)


setorder(
  data,
  -Price
)



# Top 20 Expensive Products

top_products <- data[
  order(-Price)
][1:20]


print(top_products)



# Highest Quantity Transactions

top_quantity <- data[
  order(-Quantity)
][1:20]

print(top_quantity)



############################################################
# Part 6 : In-place Column Updates
############################################################


data[,Revenue :=
      Quantity * Price]


data[,DiscountAmount :=
      Revenue * Discount / 100]


data[,GSTAmount :=
      Revenue * GST / 100]


data[,NetRevenue :=
      Revenue - DiscountAmount + GSTAmount]


head(data)



############################################################
# Part 7 : Index Keying
############################################################


setkey(
  data,
  CustomerID
)


customer_search <-
  data["CUST10000"]


print(customer_search)



setkey(
  data,
  ProductID
)


product_search <-
  data["PROD100"]


print(product_search)



############################################################
# Part 8 : Grouping and Aggregation
############################################################


# Customer Summary

customer_summary <- data[,
 .(
   TotalOrders=.N,
   TotalRevenue=sum(NetRevenue),
   AverageRevenue=mean(NetRevenue)
 ),
 by=CustomerID]


# Product Summary

product_summary <- data[,
 .(
   TotalQuantity=sum(Quantity),
   TotalRevenue=sum(NetRevenue)
 ),
 by=ProductName]



# City Summary

city_summary <- data[,
 .(
   Transactions=.N,
   TotalRevenue=sum(NetRevenue)
 ),
 by=City]



# Category Summary

category_summary <- data[,
 .(
   TotalRevenue=sum(NetRevenue),
   AverageRevenue=mean(NetRevenue)
 ),
 by=Category]



############################################################
# Part 9 : Business Reports
############################################################


fwrite(
 customer_summary,
 "Output/customer_summary.csv"
)


fwrite(
 product_summary,
 "Output/product_summary.csv"
)


fwrite(
 city_summary,
 "Output/city_summary.csv"
)


fwrite(
 category_summary,
 "Output/category_summary.csv"
)



############################################################
# Part 10 : Business Analysis
############################################################


print(
 city_summary[
   which.max(TotalRevenue)
 ]
)


print(
 product_summary[
   which.max(TotalRevenue)
 ]
)


print(
 customer_summary[
   order(-TotalOrders)
 ][1]
)


print(
 data[
   ,.(Count=.N),
   by=PaymentMethod
 ][order(-Count)]
)


print(
 mean(data$NetRevenue)
)


print(
 category_summary[
   which.max(TotalRevenue)
 ]
)



############################################################
# Part 11 : Visualization
############################################################


png(
 "Output/city_transactions.png"
)

barplot(
 city_summary$Transactions,
 names.arg=city_summary$City,
 main="Transactions by City"
)

dev.off()



png(
 "Output/category_revenue.png"
)

barplot(
 category_summary$TotalRevenue,
 names.arg=category_summary$Category,
 main="Revenue by Category"
)

dev.off()



top_customer_plot <-
customer_summary[
 order(-TotalRevenue)
][1:20]


png(
 "Output/top_customers.png"
)

barplot(
 top_customer_plot$TotalRevenue,
 names.arg=top_customer_plot$CustomerID,
 las=2,
 main="Top 20 Customers"
)

dev.off()



payment <-
data[,
 .N,
 by=PaymentMethod]

png(
 "Output/payment_distribution.png"
)

barplot(
 payment$N,
 names.arg=payment$PaymentMethod,
 main="Payment Distribution"
)

dev.off()



cat("PROJECT COMPLETED SUCCESSFULLY")