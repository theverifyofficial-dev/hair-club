import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hair_club/Model/Shop_model.dart';
import 'package:hair_club/Screen/Customer/Booking/Booked_salon.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class BookingScreen extends StatefulWidget {
  final ShopModel shop;

  const BookingScreen({super.key, required this.shop});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  bool isBooking = false;

  List<CategoryDetailModel> selectedServices = [];

  String? selectedBarber;

  int selectedDateIndex = 0;

  String? selectedTime;

  List<DateTime> bookingDates = [];

  final List<String> timeSlots = [
    "09:00 AM",

    "10:00 AM",

    "11:00 AM",

    "12:00 PM",

    "01:00 PM",

    "02:00 PM",

    "03:00 PM",

    "04:00 PM",

    "05:00 PM",

    "06:00 PM",
  ];

  int get totalAmount {
    int total = 0;

    for (final service in selectedServices) {
      total += int.tryParse(service.price) ?? 0;
    }

    return total;
  }

  @override
  void initState() {
    super.initState();

    generateDates();
  }

  void generateDates() {
    bookingDates = List.generate(
      7,

      (index) => DateTime.now().add(Duration(days: index)),
    );

    selectedDateIndex = 0;
  }

  String getDateLabel(DateTime date, int index) {
    if (index == 0) {
      return "Today";
    }

    if (index == 1) {
      return "Tomorrow";
    }

    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",

      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];

    return "${date.day} ${months[date.month - 1]}";
  }

  String get selectedDateApi {
    final date = bookingDates[selectedDateIndex];

    return "${date.year}-"
        "${date.month.toString().padLeft(2, '0')}-"
        "${date.day.toString().padLeft(2, '0')}";
  }

  Future<void> bookAppointment() async {
    try {
      setState(() {
        isBooking = true;
      });

      final prefs = await SharedPreferences.getInstance();

      final customerId = prefs.getString("user_id") ?? "";

      List<String> serviceIds = selectedServices.map((e) => e.id).toList();

      final response = await http.post(
        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/saloon_booking.php",
        ),

        body: {
          "customer_id": customerId,

          "shop_id": widget.shop.id,

          "barber_id": selectedBarber ?? "",

          "services": serviceIds.join(","),

          "booking_date": selectedDateApi,

          "booking_time": selectedTime ?? "",

          "total_amount": totalAmount.toString(),
        },
      );

      final data = jsonDecode(response.body);

      if (data["status"] == true) {
        if (mounted) {
          showDialog(
            context: context,

            builder: (_) {
              return AlertDialog(
                title: const Text("Success"),

                content: const Text("Appointment booked successfully."),

                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const MyBookingsScreen(),
                        ),
                      );
                    },

                    child: const Text("OK"),
                  ),
                ],
              );
            },
          );
        }

        if (mounted) {
          setState(() {
            isBooking = false;
          });
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(title: const Text("Book Appointment"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: theme.cardColor,

                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                children: [
                  Container(
                    height: 70,
                    width: 70,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),

                      image: DecorationImage(
                        image: NetworkImage(
                          "https://verifyrealestateandservices.in/saloon/${widget.shop.shopImage}",
                        ),

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          widget.shop.shopName,

                          style: const TextStyle(
                            fontWeight: FontWeight.bold,

                            fontSize: 18,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(widget.shop.address),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Text(
              "Select Services",

              style: TextStyle(
                color: theme.textTheme.bodyLarge?.color,

                fontSize: 22,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ListView.separated(
              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              itemCount: widget.shop.categoryDetails.length,

              separatorBuilder: (_, __) => const SizedBox(height: 12),

              itemBuilder: (context, index) {
                final service = widget.shop.categoryDetails[index];

                final isSelected = selectedServices.any(
                  (e) => e.id == service.id,
                );

                return InkWell(
                  borderRadius: BorderRadius.circular(18),

                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        selectedServices.removeWhere((e) => e.id == service.id);
                      } else {
                        selectedServices.add(service);
                      }
                    });
                  },

                  child: Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary.withOpacity(.12)
                          : theme.cardColor,

                      borderRadius: BorderRadius.circular(18),

                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : Colors.grey.withOpacity(.2),
                      ),
                    ),

                    child: Row(
                      children: [
                        Checkbox(
                          value: isSelected,

                          activeColor: AppColors.primary,

                          onChanged: (_) {},
                        ),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                service.serviceName,

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,

                                  fontSize: 15,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                "₹${service.price}",

                                style: const TextStyle(
                                  color: AppColors.primary,

                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),

            Text(
              "Choose Barber",

              style: TextStyle(
                color: theme.textTheme.bodyLarge?.color,

                fontSize: 22,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 120,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                itemCount: widget.shop.barbers.length,

                itemBuilder: (context, index) {
                  final barber = widget.shop.barbers[index];

                  final selected = selectedBarber == barber.id;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedBarber = barber.id;
                      });
                    },

                    child: Container(
                      width: 100,

                      margin: const EdgeInsets.only(right: 12),

                      decoration: BoxDecoration(
                        color: selected ? AppColors.primary : theme.cardColor,

                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          CircleAvatar(
                            radius: 22,

                            backgroundImage: NetworkImage(
                              "https://verifyrealestateandservices.in/saloon/${barber.image}",
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            barber.name,

                            overflow: TextOverflow.ellipsis,

                            style: TextStyle(
                              fontWeight: FontWeight.w600,

                              color: selected
                                  ? Colors.black
                                  : theme.textTheme.bodyLarge?.color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Select Date",

              style: TextStyle(
                color: theme.textTheme.bodyLarge?.color,

                fontSize: 22,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 50,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                itemCount: bookingDates.length,

                itemBuilder: (context, index) {
                  final selected = selectedDateIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDateIndex = index;
                      });
                    },

                    child: Container(
                      margin: const EdgeInsets.only(right: 10),

                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      decoration: BoxDecoration(
                        color: selected ? AppColors.primary : theme.cardColor,

                        borderRadius: BorderRadius.circular(30),
                      ),

                      child: Center(
                        child: Text(
                          getDateLabel(bookingDates[index], index),

                          style: TextStyle(
                            color: selected
                                ? Colors.black
                                : theme.textTheme.bodyLarge?.color,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Select Time",

              style: TextStyle(
                color: theme.textTheme.bodyLarge?.color,

                fontSize: 22,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GridView.builder(
              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              itemCount: timeSlots.length,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,

                crossAxisSpacing: 10,

                mainAxisSpacing: 10,

                childAspectRatio: 2.2,
              ),

              itemBuilder: (context, index) {
                final slot = timeSlots[index];

                final selected = selectedTime == slot;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedTime = slot;
                    });
                  },

                  child: Container(
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : theme.cardColor,

                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Center(
                      child: Text(
                        slot,

                        style: TextStyle(
                          color: selected
                              ? Colors.black
                              : theme.textTheme.bodyLarge?.color,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),

      bottomNavigationBar: SafeArea(
        top: false,

        child: Container(
          padding: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,

            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10),
            ],
          ),

          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text("Total"),

                    Text(
                      "₹$totalAmount",

                      style: const TextStyle(
                        fontSize: 22,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                flex: 2,

                child: SizedBox(
                  height: 58,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                    ),

                    onPressed: () {
                      if (selectedServices.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Select service")),
                        );

                        return;
                      }

                      if (selectedBarber == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Select barber")),
                        );

                        return;
                      }

                      if (selectedTime == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Select time")),
                        );

                        return;
                      }

                      bookAppointment();
                    },

                    child: isBooking
                        ? const CircularProgressIndicator()
                        : Text(
                            "Continue (${selectedServices.length})",

                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
