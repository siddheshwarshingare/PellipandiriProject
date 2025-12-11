import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class ComparePackagesScreen extends StatefulWidget {
  const ComparePackagesScreen({super.key});

  @override
  State<ComparePackagesScreen> createState() => _ComparePackagesScreenState();
}

class _ComparePackagesScreenState extends State<ComparePackagesScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('Compare Packages Screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: underLineText(
                  context,
                  // 'Compare Packages',
                  AppLocalizations.of(context).comparepackages,
                ),
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              const MyApp(),
              // SizedBox(
              //   height: 212,
              //   child: Padding(
              //     padding: const EdgeInsets.all(8.0),
              //     child: DataTable2(
              //          columnSpacing: 10,
              //         border: TableBorder.all(
              //           color: Colors.black,
              //         ),
              //         dividerThickness: 1.0,
              //         horizontalMargin: 1,
              //         headingTextStyle:
              //             Theme.of(context).textTheme.titleMedium?.copyWith(
              //                   fontWeight: FontWeight.normal,
              //                   color: Colors.black,
              //                 ),
              //         fixedLeftColumns: 1,
              //         headingRowColor: WidgetStateProperty.all(
              //           HexColor('FFC71D'),
              //         ),
              //         // minWidth: 600,
              //         columns: [
              //           DataColumn(
              //             label: Center(
              //               child: Text(
              //                 AppLocalizations.of(context).packages,
              //                 textAlign: TextAlign.center,
              //                 style: Theme.of(context)
              //                     .textTheme
              //                     .titleMedium
              //                     ?.copyWith(
              //                       fontWeight: FontWeight.normal,
              //                       color: Colors.black,
              //                     ),
              //               ),
              //             ),
              //             // size: ColumnSize.S,
              //           ),
              //           DataColumn(
              //             label: Center(
              //               child: Text(
              //                 AppLocalizations.of(context).duration,
              //                 textAlign: TextAlign.center,
              //                 style: Theme.of(context)
              //                     .textTheme
              //                     .titleMedium
              //                     ?.copyWith(
              //                       fontWeight: FontWeight.normal,
              //                       color: Colors.black,
              //                     ),
              //               ),
              //             ),
              //             // size: ColumnSize.S,
              //           ),
              //           //Contact Number Can Be Viewed
              //           DataColumn(
              //             label: Center(
              //               child: Text(
              //                 // "Contact Number\nCan Be Viewed",
              //                 AppLocalizations.of(context)
              //                     .contactslimit,
              //                 textAlign: TextAlign.center,
              //                 style: Theme.of(context)
              //                     .textTheme
              //                     .titleMedium
              //                     ?.copyWith(
              //                       fontWeight: FontWeight.normal,
              //                       //when we r trying to increase the fontsize then text is going out of the box.
              //                       fontSize: 11,
              //                       color: Colors.black,
              //                     ),
              //               ),
              //             ),
              //             // size: ColumnSize.L,
              //           ),
              //           //Cost
              //           DataColumn(
              //             label: Center(
              //               child: Text(
              //                 AppLocalizations.of(context).cost,
              //                 textAlign: TextAlign.center,
              //                 style: Theme.of(context)
              //                     .textTheme
              //                     .titleMedium
              //                     ?.copyWith(
              //                       fontWeight: FontWeight.normal,
              //                       color: Colors.black,
              //                     ),
              //               ),
              //             ),
              //             // size: ColumnSize.S,
              //           ),
              //         ],
              //         rows: [
              //           DataRow(
              //             cells: [
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     AppLocalizations.of(context).free,
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     AppLocalizations.of(context).na,
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     AppLocalizations.of(context).na,
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     AppLocalizations.of(context).na,
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //             ],
              //           ),
              //           //Pasupu Parani
              //           DataRow(
              //             cells: [
              //               DataCell(
              //                 Text(
              //                   // "Pasupu Parani",
              //                   AppLocalizations.of(context).pasupuparani,
              //                   textAlign: TextAlign.center,
              //                   style: Theme.of(context)
              //                       .textTheme
              //                       .titleMedium
              //                       ?.copyWith(
              //                         fontWeight: FontWeight.normal,
              //                         color: Colors.black,
              //                       ),
              //                 ),
              //               ),
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     "3 ${AppLocalizations.of(context).months}",
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     "60",
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     "1500",
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //             ],
              //           ),
              //           //Kalyana Tilakam
              //           DataRow(
              //             cells: [
              //               DataCell(
              //                 Text(
              //                   // "Kalyana Tilakam",
              //                   AppLocalizations.of(context).kalyanathilakam,
              //                   textAlign: TextAlign.center,
              //                   style: Theme.of(context)
              //                       .textTheme
              //                       .titleMedium
              //                       ?.copyWith(
              //                         fontWeight: FontWeight.normal,
              //                         color: Colors.black,
              //                       ),
              //                 ),
              //               ),
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     "3 ${AppLocalizations.of(context).months}",
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     "60",
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //               DataCell(
              //                 Center(
              //                   child: Text(
              //                     "2115",
              //                     textAlign: TextAlign.center,
              //                     style: Theme.of(context)
              //                         .textTheme
              //                         .titleMedium
              //                         ?.copyWith(
              //                           fontWeight: FontWeight.normal,
              //                           color: Colors.black,
              //                         ),
              //                   ),
              //                 ),
              //               ),
              //             ],
              //           ),
              //         ]),
              //   ),500
              // ),

              SizedBox(
                height: 600,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DataTable2(
                      border: TableBorder.all(
                        color: Colors.black,
                      ),
                      dividerThickness: 1.0,
                      horizontalMargin: 4,
                      columnSpacing: 10,
                      dataRowHeight: 70,
                      headingRowHeight: 70,
                      headingTextStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                              ),
                      fixedLeftColumns: 1,
                      headingRowColor: WidgetStateProperty.all(
                        HexColor('FFC71D'),
                      ),
                      minWidth: 600,
                      columns: [
                        //I Changed  DataColumn to DataColumn2
                        DataColumn2(
                          label: Center(
                            child: Text(
                              AppLocalizations.of(context).features,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: Colors.black,
                                  ),
                            ),
                          ),
                          size: ColumnSize.S,
                        ),
                        DataColumn2(
                          label: Center(
                            child: Text(
                              AppLocalizations.of(context).free,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: appThemeMerunColor,
                                  ),
                            ),
                          ),
                          size: ColumnSize.S,
                        ),
                        DataColumn2(
                          label: Center(
                            child: Text(
                              "Kalyana \n Srikaram",
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: appThemeMerunColor,
                                  ),
                            ),
                          ),
                          size: ColumnSize.S,
                        ),
                        DataColumn2(
                          label: Center(
                            child: Text(
                              AppLocalizations.of(context).pasupuparaninew,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: appThemeMerunColor,
                                  ),
                            ),
                          ),
                          size: ColumnSize.S,
                        ),
                        DataColumn2(
                          label: Center(
                            child: Text(
                              AppLocalizations.of(context).kalyanathilakamnew,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: appThemeMerunColor,
                                  ),
                            ),
                          ),
                          size: ColumnSize.S,
                        ),
                        DataColumn2(
                          label: Center(
                            child: Text(
                              AppLocalizations.of(context).subhasankalpamnew,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: appThemeMerunColor,
                                  ),
                            ),
                          ),
                          size: ColumnSize.S,
                        ),
                        //SubhaSankalpam VIP Packges Added
                        // DataColumn2(
                        //   label: Center(
                        //     child: Text(
                        //       AppLocalizations.of(context).subhasankalpamvip,
                        //       textAlign: TextAlign.center,
                        //       style: Theme.of(context)
                        //           .textTheme
                        //           .titleMedium
                        //           ?.copyWith(
                        //             fontWeight: FontWeight.normal,
                        //             color: appThemeMerunColor,
                        //           ),
                        //     ),
                        //   ),
                        //   size: ColumnSize.S,
                        // ),
                      ],
                      rows: [
                        //Matching Percentage Criteria
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context)
                                    .matchingpercentagecriteria,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Add to favourites
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).addtofavourites,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Send Interest
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).sendinterest,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),

                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Send Messages
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).sendmessages,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),

                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Add 3 Photos (Free user can upload only 1 Photo)
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).add3photos,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),

                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Documents Upload
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).documentsupload,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Horoscope Upload
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).horoscopeupload,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Relationship Manager Assistance
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context)
                                    .relationshipmanagerassistance,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Events Attending
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).parichayavedika,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),

                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Share to Whatsapp
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).sharetowhatsapp,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Advanced Search
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).advancedsearch,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Privacy Settings
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).privacysettings,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Top on Search
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).toponsearch,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Displaying on Home of Website
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context)
                                    .displayingonhomeofwebsite,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Inbox notifications
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).inboxnotifications,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Profile Completeness
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context)
                                    .profilecompleteness,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Verify Badge (User need to upload Documents)
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).verifiedbadge,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Premium Badge
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).premiumbadge,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Complimentry Gifts (After Successful Marriage)
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context).complimentrygifts,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),

                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                        //Profile Writing Assistance
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                AppLocalizations.of(context)
                                    .profilewritingassistance,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    ),
                              ),
                            ),

                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const DataCell(
                              Center(
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            // const DataCell(
                            //   Center(
                            //     child: Icon(
                            //       Icons.check_circle,
                            //       color: Colors.green,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ]),
                ),
              ),

              const SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Table(
        border: TableBorder.all(),
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        children: [
          TableRow(
            decoration:
                const BoxDecoration(color: Color.fromARGB(255, 229, 243, 38)),
            children: [
              TableCell(
                child: Center(
                  child: Text(
                    AppLocalizations.of(context).membership,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                ),
              ),
              TableCell(
                child: Center(
                  child: Text(
                    AppLocalizations.of(context).duration,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                ),
              ),
              TableCell(
                child: Center(
                  child: Text(
                    AppLocalizations.of(context).contactlimit,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                ),
              ),
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context).cost,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          TableRow(
            children: [
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context).free,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
              ),
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context).na,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
              ),
              const TableCell(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      '0',
                      style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                          fontSize: 15),
                    ),
                  ),
                ),
              ),
              const TableCell(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      '0',
                      style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                          fontSize: 15),
                    ),
                  ),
                ),
              ),
            ],
          ),
          TableRow(
            children: [
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Center(
                    child: Text(
                      "Kalyana Srikaram",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
              ),
              TableCell(
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            ' ${3} ${AppLocalizations.of(context).months}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const TableCell(
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            '25',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const TableCell(
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            'Rs. 999',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          TableRow(
            children: [
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context).pasupuparani,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
              ),
              TableCell(
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            ' ${3} ${AppLocalizations.of(context).months}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                          ),
                        ),
                      ),
                    ),
                    const Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            ' ${6} ${AppLocalizations.of(context).months}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                          ),
                        ),
                      ),
                    ),
                    const Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            ' ${9} ${AppLocalizations.of(context).months}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const TableCell(
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            '60',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            '100',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            '150',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const TableCell(
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            'Rs. 1800',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            'Rs. 3000',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            'Rs. 5000',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          TableRow(
            children: [
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context).kalyanathilakam,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
              ),
              TableCell(
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            ' ${3} ${AppLocalizations.of(context).months}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                          ),
                        ),
                      ),
                    ),
                    const Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            ' ${6} ${AppLocalizations.of(context).months}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                          ),
                        ),
                      ),
                    ),
                    const Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            ' ${9} ${AppLocalizations.of(context).months}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const TableCell(
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            '60',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            '100',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            '150',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const TableCell(
                child: Column(
                  children: [
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            'Rs. 2200',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            'Rs. 3500',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.black,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            'Rs. 5500',
                            style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          TableRow(
            children: [
              TableCell(
                child: Center(
                  child: Text(
                    AppLocalizations.of(context).subhasankalpam,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                ),
              ),
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      ' ${3} ${AppLocalizations.of(context).months}',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
              ),
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context).contactlimitupto,
                      //'${AppLocalizations.of(context).min} 60 - ${AppLocalizations.of(context).max} 100',
                      style: const TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                          fontSize: 15),
                    ),
                  ),
                ),
              ),
              const TableCell(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      'Rs. 6000',
                      style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                          fontSize: 15),
                    ),
                  ),
                ),
              ),
            ],
          ),
          //Subha Sankalpam VIP
          TableRow(
            children: [
              TableCell(
                child: Center(
                  child: Text(
                    AppLocalizations.of(context).subhasankalpamvip,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                ),
              ),
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      ' ${3} ${AppLocalizations.of(context).months}',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
              ),
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context).contactlimitupto,
                      //'${AppLocalizations.of(context).min} 60 - ${AppLocalizations.of(context).max} 100',
                      style: const TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                          fontSize: 15),
                    ),
                  ),
                ),
              ),
              const TableCell(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      'Rs. 9999',
                      style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                          fontSize: 15),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
