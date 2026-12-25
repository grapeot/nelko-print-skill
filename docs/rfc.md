# Technical design

Shipping Printer Pro handles the Bluetooth connection, PDF rendering, and printing. A native computer-use tool operates the app because this path produced a complete physical label on the target model. The app connects to the device's BLE entry. Direct GATT printing and a headless job interface would require separate protocol validation.

The preflight entry point runs an optional Swift script using macOS PDFKit. It accepts one regular PDF, checks readability and encryption, and checks the page count, media box, crop box, and portrait orientation. A one-point tolerance allows for PDF generators that round metric page dimensions. On success it reports the page size. It uses exit status 1 for an ineligible PDF and 2 for incorrect arguments.

The user's print request supplies the file and target. The skill checks the app's visible connection state and preview, submits once, and checks for a new history entry. If delivery is uncertain, the operator checks physical output before trying again.
