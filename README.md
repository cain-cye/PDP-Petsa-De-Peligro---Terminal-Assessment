# PDP: Petsa De Peligro App

A dormitory allowance and expense tracker built with Flutter for Filipino college students (PC16 Mobile Development Terminal Assessment).

---

## Overview

*PDP: Petsa De Peligro App* helps dormitory students stretch a limited weekly or monthly allowance across competing daily needs without running out of cash before their next remittance arrives.

* ***Real-Time Dorm Wallet:*** Dynamically tracks remaining allowance against total budget, with an inline edit option to adjust the allowance anytime.
* ***Peligro Mode Alert:*** Smoothly shifts from *Safe Mode* (Emerald #10B981) to *Peligro Mode* (Danger Red #DC3545) via AnimatedContainer when funds run low.
* ***4-Category Split:*** Automatically totals spending and item ratios across *Meals*, *Projects*, *Commute*, and *Others*.
* ***Validated Expense Logging:*** Prevents blank titles, zero/negative values, and invalid inputs using GlobalKey<FormState> and TextFormField validators, with a *Paid/Done vs. Planned* status toggle.
* ***Filtering, Detail View & Bulk Actions:*** Includes horizontal category filter chips, an EntryDetailScreen for inspecting/editing/deleting items, a 3-dot PopupMenuButton (*Check All*, *Uncheck All*, *Delete All*), and a custom empty state ("Walang gastos yet—tipid mode!").

---

## Tools

* ***Framework:*** Flutter SDK (Material 3)
* ***Language:*** Dart
* ***UI & Styling:*** Custom Mint & Slate Palette (#0F172A, #10B981, #F8FAFC) & Danger Red (#DC3545)
* ***State & Navigation:*** StatefulWidget (setState), Named Routes ('/', '/add-entry', '/detail'), and ModalRoute Arguments
* ***IDE & Version Control:*** Visual Studio Code, Git & GitHub

---

## How to Use

1. ***Clone the repository:***
```bash
git clone https://github.com/cain-cye/PDP-Petsa-De-Peligro---Terminal-Assessment.git
cd PDP-Petsa-De-Peligro---Terminal-Assessment
code .

```
2. Open a new terminal using `ctrl + ~` on your keyboard, then type:
```bash
flutter run -d chrome/edge

```

Or download app on releases.
