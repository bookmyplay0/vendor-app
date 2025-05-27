

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../utils/constants.dart';
import '../models/refund_detail_model.dart';
import 'dotted_line.dart';

class RefundSummary extends StatelessWidget {
  RefundDetailModel refundModel;

  RefundSummary(this.refundModel);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        children: [
          Column(children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Refund Amount",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(fontWeight: FontWeight.w400),
                  ),
                  Text(
                    "₹${refundModel.refund_amount}",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(fontWeight: FontWeight.w500),
                  )
                ],
              ),
            ),
            if(refundModel.cancelled_at!=null)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "Refund Date and Time",
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall!
                            .copyWith(fontWeight: FontWeight.w400),
                      ),
                    ),
                    Text(
                      "${refundModel.cancelled_at}",
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall!
                          .copyWith(fontWeight: FontWeight.w500),
                    )
                  ],
                ),
              ),
            if(refundModel.refunded_at!=null)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "Expected Date",
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall!
                            .copyWith(fontWeight: FontWeight.w400),
                      ),
                    ),
                    Text(
                      "${refundModel.refunded_at}",
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall!
                          .copyWith(fontWeight: FontWeight.w500),
                    )
                  ],
                ),
              )
          ]),
          SizedBox(height: 8,),
          DottedLine(),
          SizedBox(height: 8,),
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Text(
                refundModel.message!,
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    color: primaryOrange, fontWeight: FontWeight.w700),
              ),
            ),
          )
        ],
      ),
    );
  }
}
