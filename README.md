# Intermediate SQL - Contoso Sales Analysis

### Overview
 Comprehensive analysis of customer behavior, retention patterns, and lifetime value to help an e-commerce business boost customer loyalty and optimize long-term revenue growth.
### Business Questions

1. **Customer Segmentation**: Who are our most valuable customers?

2. **Cohort Analysis**: How do different customer groups generate revenue?

3. **Retention Analysis**: Which customers haven't purchased recently?

### Analysis Approach

#### Clean Up Data

**Query** : [0_create_view.sql](0_create_view.sql)

1. Aggregated sales and customer data into revenue metrics
2. Calculated first purchase dates for cohort analysis
3. Created view combining transactions and customer details

#### 1. Customer Segmentation

* Query: [1_customer_segmentation.sql](1_customer_segmentation.sql)

1. Categorized customers based on total lifetime value (LTV)
2. Assigned customers to High, Mid, and Low-value segments
3. Calculated key metrics like total revenue

#### Visualization

![1_customer_segmentation](images/1_customer_segmentation.png)

*Customer Segmentation - Total LTV Distribution*

**📊 Key Findings**

* High-value segment (25% of customers) drives 66% of revenue ($135.4M)
* Mid-value segment (50% of customers) generates 32% of revenue ($66.6M)
* Low-value segment (25% of customers) accounts for 2% of revenue ($4.3M)

**💡 Business Insights**

* High-Value (66% revenue): Offer premium membership program to 12,372 VIP customers, as losing one customer significantly impacts revenue
* Mid-Value (32% revenue): Create upgrade paths through personalized promotions, with potential $66.6M → $135.4M revenue opportunity
* Low-Value (2% revenue): Design re-engagement campaigns and price-sensitive promotions to increase purchase frequency

#### 2. Cohort Analysis

* Query: [2_cohort_analysis.sql](/2_cohort_analysis.sql)

1. Tracked revenue and customer count per cohorts
2. Cohorts were grouped by year of first purchase
3. Analyzed customer revenue at a cohort level

#### Visualizations

![cohort_analysis](images/2_cohort_analysis_2.png)

*Average Customer Revenue by Cohort Year*

![cohort_analysis](images/2_cohort_analysis.png)

*Cohort Revenue and Customer Count by First Purchase Year*

**📊 Key Findings (Cohort Analysis)**

Customer Revenue Decline

* Early cohorts (2016–2019) had strong customer revenue (~$2,800+).

* Recent cohort (2024) shows the lowest average revenue at $1,972, indicating a consistent drop.

Revenue and Customer Volume Peaked

* Highest total revenue and customer acquisition occurred in 2022–2023.

* Both metrics sharply declined in 2024, signaling reduced acquisition or engagement effectiveness.

High Variability Across Years

* Revenue and customer count fluctuated sharply, with notable drops in 2020 (COVID impact) and 2024, suggesting instability in growth and retention strategies.


**💡 Business Insights & Recommendations**

Re-Engage Newer Cohorts (2022–2024)

* Use personalized email campaigns, exclusive deals, and win-back offers to increase retention and repeat purchases.

Learn from High-Performing Cohorts (2016–2019)

* Analyze marketing channels, onboarding experience, and product offerings that led to higher LTV in earlier years and replicate them.

Stabilize Revenue with Loyalty Programs

* Introduce tiered rewards or subscriptions to build long-term value and flatten volatility in revenue.

Diagnose 2024 Dropoff

* Audit product pricing, user experience, and customer service for 2024 cohorts to uncover root causes of low revenue and fix quickly.

Forecasting & Planning

* Use cohort trends to guide budget allocations, ad spend, and retention tactics in advance to prevent further decline in 2025.

#### 3. Customer Retention

Query: [3_retention_analysis.sql](3_retention_analysis.sql)

Identified customers at risk of churning
Analyzed last purchase patterns
Calculated customer-specific metrics

#### Visualization

![retention_analysis](images/3_retention_analysis.png)

*Total Customer Retention and Churn by Cohort Year*

**📊 Key Findings**

Churn Rate Stabilizes at ~90%
* All cohorts—from 2015 to 2023—show that around 90% of customers have churned after 6+ months, indicating a consistent long-term trend.

Low Retention Is Systemic
* Active customer retention remains low (8–10%) across all cohorts, signaling an ongoing structural issue rather than one limited to specific years.

Newer Cohorts Show No Improvement
* 2022 and 2023 cohorts are already exhibiting the same churn trajectory, showing no evidence of improved retention despite more recent acquisition.

**💡 Business Insights**

Target the First 12 Months Aggressively

* Introduce strong onboarding, welcome offers, and personalized messaging to improve early retention while the customer is most active.

Build a Win-Back Strategy

* Reactivate churned users with behavior-based email flows, discounts, or exclusive product drops. Focus especially on high-LTV churned users.

Churn Prediction & Early Intervention

* Implement machine learning models or rule-based triggers to predict churn and intervene before the customer drops off.

Subscription or Loyalty Models

* Consider building membership benefits, tiered rewards, or a paid loyalty program to extend the customer lifecycle.

Retention as a KPI

* Make cohort-based retention metrics a monthly KPI, not just revenue or acquisition, to track performance and incentivize long-term planning.

### Technical Details

1. **Database**: PostgreSQL
2. **Analysis Tools**: PostgreSQL, Dbeaver, PGAdmin
3. **Visualization**: ChatGPT