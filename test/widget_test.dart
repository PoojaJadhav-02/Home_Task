import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_assignment/main.dart';

void main() {
  testWidgets('Spend Summary App can add transaction and update state', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SpendSummaryApp());

    // 1. Verify that the initial screen renders total spend of ₹24,850
    expect(find.text('TOTAL SPEND'), findsOneWidget);
    expect(find.text('₹24,850'), findsOneWidget);
    expect(find.text('Starbucks Coffee'), findsOneWidget);

    // 2. Tap the Floating Action Button to open the bottom sheet
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    // Verify the bottom sheet has opened
    expect(find.text('New Expense'), findsOneWidget);
    expect(find.text('Transaction Title'), findsOneWidget);
    expect(find.text('Amount Spent'), findsOneWidget);

    // 3. Enter transaction details
    // Find text fields
    final titleTextField = find.widgetWithText(TextField, 'Transaction Title');
    final amountTextField = find.widgetWithText(TextField, 'Amount Spent');
    
    expect(titleTextField, findsOneWidget);
    expect(amountTextField, findsOneWidget);

    await tester.enterText(titleTextField, 'Cinema Ticket');
    await tester.enterText(amountTextField, '500');
    
    // Select a category (e.g., 'Entertainment')
    final entertainmentCategoryTab = find.text('Entertainment').last;
    expect(entertainmentCategoryTab, findsOneWidget);
    await tester.tap(entertainmentCategoryTab);
    await tester.pump();

    // Tap the 'Add Expense' button to submit
    final addButton = find.widgetWithText(ElevatedButton, 'Add Expense');
    expect(addButton, findsOneWidget);
    await tester.tap(addButton);
    
    // Pump and settle to close the bottom sheet
    await tester.pumpAndSettle();

    // 4. Verify that the bottom sheet is closed
    expect(find.text('New Expense'), findsNothing);

    // 5. Verify the new transaction 'Cinema Ticket' is now in the list
    expect(find.text('Cinema Ticket'), findsOneWidget);

    // 6. Verify that the Header Card total spend has updated to ₹25,350 (24,850 + 500)
    expect(find.text('₹25,350'), findsOneWidget);
  });
}
