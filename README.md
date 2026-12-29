# Cart_Abandonment_Analysis
Cart abandonment funnel analysis on Google's GA4 sample e-commerce data using SQL, Google BigQuery and Power BI, with an interactive dashboard and an A/B test recommendation.

# Cart Abandonment Analysis

## Business question
Where in the checkout flow are customers dropping off most, and what
should the product team fix first?

## Answer
The biggest loss after adding to cart is **between cart and checkout**:
3,025 of 4,525 cart sessions (66.9%) did not go on to begin checkout.
The product team should look at this step first.

## Data and tools
Google's public GA4 sample e-commerce data (Google Merchandise Store),
January 2021. BigQuery (SQL). Power BI dashboard in progress.

## Data check (event counts)
No events were missing a session ID or user ID.

| Event | Count |
|---|---|
| page_view | 419,004 |
| user_engagement | 250,097 |
| scroll | 138,997 |
| session_start | 116,549 |
| first_visit | 88,873 |
| view_item | 86,971 |
| view_promotion | 53,885 |
| add_to_cart | 15,522 |
| begin_checkout | 11,034 |
| select_item | 10,229 |
| view_search_results | 7,815 |
| add_shipping_info | 3,952 |
| select_promotion | 2,948 |
| add_payment_info | 2,841 |
| purchase | 1,204 |
| click | 217 |
| view_item_list | 9 |

## Method
Session-level funnel with steps required in order: view item, add to
cart, begin checkout, add payment, purchase. Shipping is not included.

## Overall funnel
| Step | Sessions | Continued | Lost |
|---|---|---|---|
| Viewed item | 23,105 | - | - |
| Added to cart | 4,525 | 19.6% | 80.4% |
| Began checkout | 1,500 | 33.1% | 66.9% |
| Added payment | 1,108 | 73.9% | 26.1% |
| Purchased | 809 | 73.0% | 27.0% |

- Cart abandonment: 82.1%
- View to purchase: 3.5%

## By device
| Device | Viewed | Cart | Checkout | Payment | Purchased | Cart to checkout | Abandonment |
|---|---|---|---|---|---|---|---|
| Desktop | 13,438 | 2,635 | 858 | 622 | 447 | 32.6% | 83.0% |
| Mobile | 9,111 | 1,792 | 604 | 456 | 341 | 33.7% | 81.0% |
| Tablet | 556 | 98 | 38 | 30 | 21 | 38.8% | 78.6% |

Desktop and mobile are similar. The tablet sample is small.

## New vs returning visitors
| Type | Viewed | Cart | Checkout | Payment | Purchased | Cart to checkout | Abandonment |
|---|---|---|---|---|---|---|---|
| New | 16,466 | 2,540 | 712 | 473 | 330 | 28.0% | 87.0% |
| Returning | 6,639 | 1,985 | 788 | 635 | 479 | 39.7% | 75.9% |

| Step | New | Returning |
|---|---|---|
| View to cart | 15.4% | 29.9% |
| Cart to checkout | 28.0% | 39.7% |
| Checkout to payment | 66.4% | 80.6% |
| Payment to purchase | 69.8% | 75.4% |

New visitors did worse at every step.

## By traffic source (how the user was first acquired)
| Source | Viewed | Cart | Checkout | Payment | Purchased | Cart to checkout | Abandonment |
|---|---|---|---|---|---|---|---|
| Organic | 7,840 | 1,396 | 455 | 334 | 237 | 32.6% | 83.0% |
| (none) | 5,280 | 1,053 | 329 | 248 | 185 | 31.2% | 82.4% |
| Referral | 4,136 | 883 | 300 | 228 | 174 | 34.0% | 80.3% |
| Other | 3,310 | 605 | 187 | 121 | 82 | 30.9% | 86.4% |
| Data deleted | 1,545 | 427 | 182 | 143 | 106 | 42.6% | 75.2% |
| Paid (cpc) | 994 | 161 | 47 | 34 | 25 | 29.2% | 84.5% |

The clearly named sources differ only modestly.

## What to fix first
Improve cart-to-checkout for new visitors. A/B test showing delivery
costs, returns information and guest checkout (if not already offered)
on the cart page. Measure cart-to-checkout rate.

## Limitations
- Sample data with masked values, from one store and one month.
- Sessions with missing or out-of-order steps drop out.
- The data shows where people stop, not why.
