import 'package:RegisterMyPlayOwner/view/transaction_details_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import '../models/wallet_balance_model.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';

class TransactionCard extends StatelessWidget {
  const TransactionCard({super.key, required this.transactionModel});
  final TransactionDatum transactionModel;

  Color _getStatusColor() {
    switch (transactionModel.vendorStatus) {
      case "SUCCESS":
        return const Color(0xFF10B981);
      case "PENDING":
        return const Color(0xFFF59E0B);
      case "FAILED":
        return const Color(0xFFEF4444);
      case "REFUNDED":
        return const Color(0xFF3B82F6);
      default:
        return const Color(0xFF6B7280);
    }
  }

  Color _getStatusBackgroundColor() {
    switch (transactionModel.vendorStatus) {
      case "SUCCESS":
        return const Color(0xFF10B981).withOpacity(0.1);
      case "PENDING":
        return const Color(0xFFF59E0B).withOpacity(0.1);
      case "FAILED":
        return const Color(0xFFEF4444).withOpacity(0.1);
      case "REFUNDED":
        return const Color(0xFF3B82F6).withOpacity(0.1);
      default:
        return const Color(0xFF6B7280).withOpacity(0.1);
    }
  }

  IconData _getStatusIcon() {
    switch (transactionModel.vendorStatus) {
      case "SUCCESS":
        return Icons.check_circle_rounded;
      case "PENDING":
        return Icons.schedule_rounded;
      case "FAILED":
        return Icons.cancel_rounded;
      case "REFUNDED":
        return Icons.settings_backup_restore_rounded;
      default:
        return Icons.help_outline_rounded;
    }
  }

  IconData _getTransactionTypeIcon() {
    // You can customize this based on your transaction types
    switch (transactionModel.type.toLowerCase()) {
      case "withdrawal":
      case "withdraw":
        return Icons.arrow_upward_rounded;
      case "deposit":
      case "credit":
        return Icons.arrow_downward_rounded;
      case "transfer":
        return Icons.swap_horiz_rounded;
      case "refund":
        return Icons.settings_backup_restore_rounded;
      default:
        return Icons.account_balance_wallet_rounded;
    }
  }

  Color _getAmountColor() {
    // You can customize this based on transaction type
    if (transactionModel.type.toLowerCase().contains("withdrawal") ||
        transactionModel.type.toLowerCase().contains("withdraw")) {
      return const Color(0xFFEF4444);
    }
    return const Color(0xFF10B981);
  }

  String _getAmountPrefix() {
    if (transactionModel.type.toLowerCase().contains("withdrawal") ||
        transactionModel.type.toLowerCase().contains("withdraw")) {
      return "-";
    }
    return "+";
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Add haptic feedback for better UX
        HapticFeedback.lightImpact();
        pushScreen(
          context,
          screen: TransactionDetailsPage(
            transID: transactionModel.id.toString(),
          ),
          withNavBar: false,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey[100]!,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Transaction icon and title row
              Row(
                children: [
                  // Transaction type icon
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: _getStatusBackgroundColor(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getTransactionTypeIcon(),
                      color: _getStatusColor(),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Transaction title and type
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transactionModel.vendorTitle,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF111827),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          transactionModel.type,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Amount and status row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Status badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusBackgroundColor(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getStatusIcon(),
                          color: _getStatusColor(),
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          transactionModel.vendorStatus,
                          style: TextStyle(
                            fontSize: 13,
                            color: _getStatusColor(),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Amount
                  Text(
                    "${_getAmountPrefix()}₹${transactionModel.vendorAmount}",
                    style: TextStyle(
                      fontSize: 18,
                      color: _getAmountColor(),
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Divider
              Container(
                height: 1,
                color: Colors.grey[100],
              ),
              const SizedBox(height: 12),
              // Date and time row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.schedule_rounded,
                        color: Colors.grey[400],
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        DateFormat('E, d MMM yyyy').format(
                          DateTime.parse(transactionModel.createdAt.toString()),
                        ),
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    DateFormat('hh:mm a').format(
                      DateTime.parse(transactionModel.createdAt.toString()),
                    ),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
