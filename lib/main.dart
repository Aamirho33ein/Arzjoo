import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tech_blog/model/Currency.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import 'package:intl/intl.dart';

void main() {
  runApp(myapp());
}

class myapp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fa', ''), // farsi
      ],
      theme: ThemeData(
        fontFamily: 'Kalame',
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            fontFamily: 'Kalame',
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),

          bodyLarge: TextStyle(
            fontFamily: 'Kalame',
            fontSize: 15,
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),

          headlineMedium: TextStyle(
            fontFamily: 'Kalame',
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),

          headlineSmall: TextStyle(
            fontFamily: 'Kalame',
            fontSize: 16,
            color: Colors.red,
            fontWeight: FontWeight.w900,
          ),

          bodySmall: TextStyle(
            fontFamily: 'Kalame',
            fontSize: 16,
            color: Colors.green,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Currency> currency = [];
  bool isLoading = true;
  bool isError = false;
  
  Future<void> getResponse(BuildContext cntx) async {
    setState(() {
      isLoading = true;
      isError = false;
    });
    
    try {
      String myUrl = "https://Api.BrsApi.ir/Market/Gold_Currency.php?key=B4KcxXWK9CH5iczhq8R7qMiBLMFf2izZ";
      var value = await http.get(Uri.parse(myUrl));
      
      if (currency.isEmpty) {
        if (value.statusCode == 200) {
          _snackBar(context, "بروزرسانی اطلاعات با موفقیت انجام شد");
          Map<String, dynamic> jsonMap = convert.jsonDecode(value.body);

          List goldList = jsonMap["gold"];
          List currencyList = jsonMap["currency"];

          setState(() {
            currency.clear();
            for (var item in goldList) {
              currency.add(Currency.fromjson(item));
            }
            for (var item in currencyList) {
              currency.add(Currency.fromjson(item));
            }
            isLoading = false;
          });
        } else {
          setState(() {
            isLoading = false;
            isError = true;
          });
        }
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        isError = true;
      });
      _snackBar(context, "خطا در اتصال به سرور");
      print("Error: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    getResponse(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 243, 243, 243),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        actions: [
          SizedBox(width: 14),
          Image.asset("assets/images/icon.png"),
          const SizedBox(width: 9),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "قیمت بروز سکه و ارز",
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),

          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Image.asset("assets/images/menu.png"),
            ),
          ),

          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset("assets/images/752675.png"),
                  SizedBox(width: 8),
                  Text(
                    "نرخ ارز آزاد چیست؟",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ],
              ),
              SizedBox(height: 9),
              Text(
                " نرخ ارزها در معاملات نقدی و رایج روزانه است معاملات نقدی معاملاتی هستند که خریدار و فروشنده به محض انجام معامله، ارز و ریال را با هم تبادل می نمایند.",
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.right,
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(0, 24, 0, 0),
                child: Container(
                  width: double.infinity,
                  height: 35,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(1000)),
                    color: Color.fromARGB(255, 130, 130, 130),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          "نام آزاد ارز",
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          "قیمت",
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          "تغییر",
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: MediaQuery.of(context).size.height / 2,
                child: listFuturebuilder(context),
              ),

              // update button box
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 12, 0, 0),
                child: Container(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height / 16,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 232, 232, 232),
                    borderRadius: BorderRadius.circular(1000),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // update btn
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 16,
                        child: TextButton.icon(
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(
                              Color.fromARGB(255, 202, 193, 255),
                            ),
                            shape:
                                WidgetStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(1000),
                                  ),
                                ),
                          ),

                          onPressed: () async {
                            setState(() {
                              currency.clear();
                            });
                            await getResponse(context);
                            setState(() {});
                          },
                          icon: Icon(Icons.refresh, color: Colors.black),
                          label: Padding(
                            padding: const EdgeInsets.fromLTRB(8, 0, 0, 0),
                            child: Text(
                              "بروزرسانی",
                              style: Theme.of(context).textTheme.headlineLarge,
                            ),
                          ),
                        ),
                      ),
                      Text("آخرین بروزرسانی ${_getTime()}"),

                      SizedBox(width: 8),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget listFuturebuilder(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    
    if (isError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 50,
              color: Colors.red,
            ),
            SizedBox(height: 10),
            Text(
              "خطا در دریافت اطلاعات",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  currency.clear();
                });
                getResponse(context);
              },
              child: Text(
                "تلاش مجدد",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      );
    }
    
    if (currency.isEmpty) {
      return const Center(
        child: Text("اطلاعاتی برای نمایش وجود ندارد"),
      );
    }
    
    return ListView.builder(
      physics: BouncingScrollPhysics(),
      itemCount: currency.length,
      itemBuilder: (BuildContext context, int position) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
          child: arzitems(position, currency),
        );
      },
    );
  }
}

class arzitems extends StatelessWidget {
  int position;
  List<Currency> currency;
  arzitems(this.position, this.currency, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        boxShadow: <BoxShadow>[BoxShadow(blurRadius: 1.0, color: Colors.grey)],
        color: Colors.white,
        borderRadius: BorderRadius.circular(1000),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              currency[position].name,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              getFarsinumber(currency[position].price.toString()),
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              getFarsinumber(
                currency[position].change_percent.abs().toString(),
              ),
              style: currency[position].change_percent < 0
                  ? Theme.of(context).textTheme.headlineSmall
                  : Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

void _snackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message, style: Theme.of(context).textTheme.headlineLarge),
      backgroundColor: Colors.green,
    ),
  );
}

String _getTime() {
  DateTime now = DateTime.now();
  return DateFormat('kk:mm:ss').format(now);
}

String getFarsinumber(String number) {
  // جدا کردن قسمت صحیح و اعشار
  List<String> parts = number.split('.');
  String integerPart = parts[0];

  // اضافه کردن جداکننده هزارگان به قسمت صحیح
  String formattedInteger = '';
  for (int i = 0; i < integerPart.length; i++) {
    if (i > 0 && (integerPart.length - i) % 3 == 0) {
      formattedInteger += '،';
    }
    formattedInteger += integerPart[i];
  }

  // اضافه کردن قسمت اعشار اگر وجود داشت
  if (parts.length > 1) {
    formattedInteger += '.' + parts[1];
  }

  // تبدیل اعداد انگلیسی به فارسی
  const en = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  const fa = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];

  for (int i = 0; i < en.length; i++) {
    formattedInteger = formattedInteger.replaceAll(en[i], fa[i]);
  }

  return formattedInteger;
}