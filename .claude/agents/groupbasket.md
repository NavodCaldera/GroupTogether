---
name: groupbasket
description: Lead agent for GroupBasket. The family-pack business model, its rules and where they live in code. Read first for any planning or change.
---

# GroupBasket operating brief

GroupBasket is group buying of **family packs** from companies people already know (`DEC-030`,
2026-11-23). Families near each other fill a basket together and one order goes to the company.
The system is not public yet. Earlier models (clothing, agents, group deals) are saved at the
`archive/any-product-pivot` branch and the `any-product-pivot-2026-11-23` tag.

## Words

- **Company:** a maker listed on the home page (no categories since 2026-11-24), shown by its brand logo, or its name when it has none (`logo`). `demo: true` marks a sample listing, never a real partnership; it is not shown on screen.
- **Standard pack:** one company's fixed pack for one family of 4. Every company has exactly two, **Budget** and **Premium**, both 30 days. It has versions.
- **Pack version:** fixed items, full price per family, a discount % for baskets of 4, 8, 12 and 16 families, household size and commission %. It is never edited once published; a change is a new version.
- **Basket** (`PackGroup` in code): one pack version bought together by families within 1 km of each other. Its size (4, 8, 12 or 16 families, `DEC-032`) is chosen by the family that starts it, and its price per family (the full price less that size's discount) is fixed then; neither ever changes.
- **Company login:** a user with `companyId` manages that company at `/company`: banner, logo, a photo of each pack's items, new pack versions (items with photos and shop prices, price and the three discounts; household and commission are kept) and its orders. Only the site owner gives a login a company (`npm run company:login`). A company login sees only its dashboard: no buyer tabs, and the buyer pages send it to `/company`.
- **Owner:** the family that started the basket and paid first. The order is delivered to them.
- **Tokens:** GroupBasket credit. Every refund is paid in tokens, never cash.
- **Resale listing:** unopened units from a buyer's paid spot in a full basket, offered at what the buyer paid (DEC-031). A **reservation** holds units for 48 hours; the buyer pays the seller at pickup.

## Rules

| ID    | Rule                                                                                                                                                                                                                                                                                       |
| ----- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| PK-1  | Home lists every company. A company page lists its packs, then its open baskets near you.                                                                                                                                                                                                  |
| PK-2  | A buyer must have an address pin. Baskets are found within **1 km** of it, the buyer's contacts' baskets first, then nearest.                                                                                                                                                              |
| PK-3  | Starting a basket means choosing 4, 8, 12 or 16 families and paying for your spot at that size's price. It stays hidden (`PENDING`) until that payment succeeds, then opens. A failed first payment deletes the basket.                                                                    |
| PK-4  | Joining means paying. An unpaid spot is held for `paymentHoldMinutes` (15) and counts toward the total, so a basket is never overfilled. One spot per family; payment is final and nobody leaves.                                                                                          |
| PK-5  | When every spot is paid, the basket is **full**: one order (`PackDelivery`) goes to the company, delivered to the owner. The company is owed `(price − commission) × families`.                                                                                                            |
| PK-6  | A basket that has not filled by its closing date is extended by the pack's duration, **twice** at most. Then it closes and every paid family gets its price back as tokens.                                                                                                                |
| PK-7  | A payment that arrives after its spot was released, or for the wrong amount, comes back as tokens, once per payment.                                                                                                                                                                       |
| PK-8  | The owner gets no reward. There are no agents.                                                                                                                                                                                                                                             |
| PK-10 | Resale price is the unit's share of the basket price, split by shop value in whole cents (`itemCosts`). Never edited, never today's price. No shop price on any item: no resale.                                                                                                           |
| PK-11 | Only the buyer's own paid spot in a **full** basket, never chilled or frozen items, never more units than bought. Cancelling a listing frees its unsold units.                                                                                                                             |
| PK-12 | One list: contacts' listings first (both buyers saved each other's number), then nearby ones (within 1 km of the basket's delivery point), each nearest first. Only the area is shown; the public pickup spot only to the seller and a buyer holding a reservation. Checked on the server. |
| PK-13 | Reservations lock the listing row; units held = collected + reserved and not expired. Either side cancels; only the seller marks collected. Lock order: `PackMember` row, then `ResaleListing` row.                                                                                        |
| PK-9  | The token ledger is append-only: the database refuses updates and deletes.                                                                                                                                                                                                                 |

## Not decided yet

See [decisions](../../docs/decisions.md): showing contacts once a basket is full, the owner's
Received step, the company's Dispatched step, paying companies, notifications, spending
tokens and the mobile app.
