import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hair_club/Custom_widget/App_shimmer.dart';
import 'package:hair_club/Model/Book_model.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:flutter/services.dart';

class AddShopScreen extends StatefulWidget {
  const AddShopScreen({super.key});

  @override
  State<AddShopScreen> createState() => _AddShopScreenState();
}

class _AddShopScreenState extends State<AddShopScreen> {

  final GlobalKey<FormState> formKey =
  GlobalKey<FormState>();

  bool isUploading = false;

  File? shopImage;

  final ImagePicker picker = ImagePicker();

  final TextEditingController shopNameController =
  TextEditingController();

  final TextEditingController startingPriceController =
  TextEditingController();

  final TextEditingController addressController =
  TextEditingController();

  final TextEditingController ownerNameController =
  TextEditingController();

  final TextEditingController ownerNumberController =
  TextEditingController();

  final TextEditingController totalSeatController =
  TextEditingController();

  final TextEditingController totalBarberController =
  TextEditingController();

  String selectedGender = "Men";

  List<dynamic> categoryServices = [];
  List<SelectedService>selectedServices = [];
  bool isLoadingCategories = false;

  final List<TextEditingController>
  barberNameControllers = [];

  final List<File?> barberImages = [];

  @override
  void initState() {

    super.initState();

    loadCategories();
  }

  @override
  void dispose() {

    shopNameController.dispose();

    startingPriceController.dispose();

    addressController.dispose();

    ownerNameController.dispose();

    ownerNumberController.dispose();

    totalSeatController.dispose();

    totalBarberController.dispose();

    for (var controller
    in barberNameControllers) {

      controller.dispose();
    }

    super.dispose();
  }

  /// GENERATE BARBER CARDS

  void generateBarbers(String value) {

    final count =
        int.tryParse(value.trim()) ?? 0;

    barberNameControllers.clear();

    barberImages.clear();

    for (int i = 0; i < count; i++) {

      barberNameControllers.add(
        TextEditingController(),
      );

      barberImages.add(null);
    }

    setState(() {});
  }

  /// PICK SHOP IMAGE

  Future<void> pickShopImage() async {

    final XFile? image =
    await picker.pickImage(

      source: ImageSource.gallery,

      imageQuality: 80,
    );

    if (image != null) {

      setState(() {

        shopImage = File(image.path);
      });
    }
  }

  /// PICK BARBER IMAGE

  Future<void> pickBarberImage(
      int index,
      ) async {

    final XFile? image =
    await picker.pickImage(

      source: ImageSource.gallery,

      imageQuality: 80,
    );

    if (image != null) {

      setState(() {

        barberImages[index] =
            File(image.path);
      });
    }
  }

  /// REMOVE BARBER

  void removeBarber(int index) {

    barberNameControllers[index]
        .dispose();

    barberNameControllers.removeAt(index);

    barberImages.removeAt(index);

    totalBarberController.text =
        barberNameControllers.length
            .toString();

    setState(() {});
  }

  Future<void> loadCategories() async {

    try {

      setState(() {
        isLoadingCategories = true;
      });

      List<dynamic> allServices = [];

      if (selectedGender == "Unisex") {

        final menResponse = await http.get(
          Uri.parse(
            "https://verifyrealestateandservices.in/saloon/show_api_cetegory.php?gender=men",
          ),
        );

        final womenResponse = await http.get(
          Uri.parse(
            "https://verifyrealestateandservices.in/saloon/show_api_cetegory.php?gender=women",
          ),
        );

        final menData =
        jsonDecode(menResponse.body);

        final womenData =
        jsonDecode(womenResponse.body);

        if (menData["status"] == true) {
          allServices.addAll(
            menData["data"],
          );
        }

        if (womenData["status"] == true) {
          allServices.addAll(
            womenData["data"],
          );
        }

        final Map<String, dynamic>
        uniqueServices = {};

        for (var service
        in allServices) {

          uniqueServices[
          service["service_name"]
          ] = service;
        }

        categoryServices =
            uniqueServices.values.toList();

      } else {

        final genderApi =
        selectedGender.toLowerCase();

        final response = await http.get(

          Uri.parse(
            "https://verifyrealestateandservices.in/saloon/show_api_cetegory.php?gender=$genderApi",
          ),
        );

        final data =
        jsonDecode(response.body);

        if (data["status"] == true) {

          categoryServices =
          data["data"];
        }
      }

    } catch (e) {

      debugPrint(e.toString());

    } finally {

      if (mounted) {

        setState(() {
          isLoadingCategories = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(

      backgroundColor:
      theme.scaffoldBackgroundColor,

      appBar: AppBar(

        elevation: 0,

        centerTitle: true,

        title: const Text(
          "Add Salon Shop",
        ),
      ),

      bottomNavigationBar: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: SizedBox(

            height: 58,

            child: ElevatedButton(

              style: ElevatedButton.styleFrom(

                backgroundColor:
                AppColors.primary,

                foregroundColor:
                Colors.black,

                shape:
                RoundedRectangleBorder(

                  borderRadius:
                  BorderRadius.circular(
                    18,
                  ),
                ),
              ),

              onPressed: isUploading
                  ? null
                  : uploadShop,

              child: isUploading

                  ? const SizedBox(

                height: 22,
                width: 22,

                child:
                CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.black,
                ),
              )

                  : const Text(

                "Create Salon",

                style: TextStyle(

                  fontSize: 17,

                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),

      body: Stack(

        children: [

        Form(

        key: formKey,

        child: SingleChildScrollView(

            padding:
            const EdgeInsets.all(20),

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

              /// COVER IMAGE

              GestureDetector(

              onTap: pickShopImage,

              child: Container(

                height: 230,

                width: double.infinity,

                decoration:
                BoxDecoration(

                  borderRadius:
                  BorderRadius.circular(
                    28,
                  ),

                  gradient:
                  const LinearGradient(

                    colors: [

                      Color(
                          0xFFD4A537),

                      Color(
                          0xFFE6C15A),
                    ],
                  ),
                ),

                child: shopImage == null

                    ? const Column(

                  mainAxisAlignment:
                  MainAxisAlignment
                      .center,

                  children: [

                    Icon(

                      Icons
                          .storefront,

                      size: 65,

                      color: Colors
                          .black,
                    ),

                    SizedBox(
                      height: 15,
                    ),

                    Text(

                      "Upload Salon Cover",

                      style:
                      TextStyle(

                        color: Colors
                            .black,

                        fontSize:
                        18,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    SizedBox(
                      height: 5,
                    ),

                    Text(

                      "Tap to choose image",

                      style:
                      TextStyle(
                        color: Colors
                            .black87,
                      ),
                    )
                  ],
                )

                    : ClipRRect(

                  borderRadius:
                  BorderRadius
                      .circular(
                    28,
                  ),

                  child:
                  Image.file(

                    shopImage!,

                    fit: BoxFit
                        .cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            sectionTitle(
              "Salon Information",
            ),

            customField(

              controller:
              shopNameController,

              hint:
              "Salon Shop Name",

              icon:
              Icons.storefront,
            ),

            customField(

              controller:
              startingPriceController,

              hint:
              "Starting Price",

              icon:
              Icons.currency_rupee,

              keyboard:
              TextInputType.number,
            ),

                Container(

                  margin: const EdgeInsets.only(
                    bottom: 15,
                  ),

                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),

                  decoration: BoxDecoration(

                    color: Theme.of(context).cardColor,

                    borderRadius:
                    BorderRadius.circular(18),
                  ),

                  child: DropdownButtonHideUnderline(

                    child: DropdownButton<String>(

                      value: selectedGender,

                      isExpanded: true,

                      items: const [

                        DropdownMenuItem(

                          value: "Men",

                          child: Text("Men"),
                        ),

                        DropdownMenuItem(

                          value: "Women",

                          child: Text("Women"),
                        ),

                        DropdownMenuItem(

                          value: "Unisex",

                          child: Text("Unisex"),
                        ),
                      ],

                      onChanged: (value) async {

                        setState(() {

                          selectedGender = value!;

                          selectedServices.clear();
                        });

                        await loadCategories();
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Container(

                  padding: const EdgeInsets.all(16),

                  margin: const EdgeInsets.only(
                    bottom: 20,
                  ),

                  decoration: BoxDecoration(

                    color: theme.cardColor,

                    borderRadius:
                    BorderRadius.circular(22),

                    boxShadow: [

                      BoxShadow(

                        color:
                        Colors.black.withOpacity(.04),

                        blurRadius: 8,
                      ),
                    ],
                  ),

                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Row(

                        children: [

                          const Icon(

                            Icons.content_cut,

                            color: AppColors.primary,
                          ),

                          const SizedBox(width: 10),

                          Text(

                            "Salon Services",

                            style: TextStyle(

                              color: theme
                                  .textTheme
                                  .bodyLarge
                                  ?.color,

                              fontSize: 18,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      ...categoryServices.map(

                            (service) {

                          final int serviceId =
                          int.parse(
                            service["id"].toString(),
                          );

                          final String serviceName =
                          service["service_name"];

                          final existingService =
                          selectedServices
                              .where(
                                (e) =>
                            e.serviceId ==
                                serviceId,
                          )
                              .toList();

                          final bool isSelected =
                              existingService
                                  .isNotEmpty;

                          final TextEditingController?
                          priceController =

                          isSelected

                              ? existingService
                              .first
                              .priceController

                              : null;

                          return Container(

                            margin:
                            const EdgeInsets.only(
                              bottom: 12,
                            ),

                            padding:
                            const EdgeInsets.all(
                              14,
                            ),

                            decoration:
                            BoxDecoration(

                              color: isSelected

                                  ? AppColors.primary
                                  .withOpacity(.08)

                                  : Colors.transparent,

                              borderRadius:
                              BorderRadius.circular(
                                16,
                              ),

                              border: Border.all(

                                color: isSelected

                                    ? AppColors.primary

                                    : Colors.grey
                                    .withOpacity(
                                  .2,
                                ),
                              ),
                            ),

                            child: Row(

                              children: [

                                Checkbox(

                                  activeColor:
                                  AppColors.primary,

                                  value: isSelected,

                                  onChanged: (_) {

                                    setState(() {

                                      if (isSelected) {

                                        selectedServices
                                            .removeWhere(

                                              (e) =>
                                          e.serviceId ==
                                              serviceId,
                                        );

                                      } else {

                                        selectedServices
                                            .add(

                                          SelectedService(

                                            serviceId:
                                            serviceId,

                                            serviceName:
                                            serviceName,

                                            priceController:
                                            TextEditingController(),
                                          ),
                                        );
                                      }
                                    });
                                  },
                                ),

                                Expanded(

                                  flex: 3,

                                  child: Text(

                                    serviceName,

                                    style:
                                    const TextStyle(

                                      fontWeight:
                                      FontWeight.w600,

                                      fontSize: 15,
                                    ),
                                  ),
                                ),

                                SizedBox(

                                  width: 110,

                                  child:
                                  TextFormField(

                                    controller:
                                    priceController,

                                    enabled:
                                    isSelected,

                                    keyboardType:
                                    TextInputType.number,

                                    inputFormatters: [

                                      FilteringTextInputFormatter
                                          .digitsOnly,
                                    ],

                                    textAlign:
                                    TextAlign.center,

                                    decoration:
                                    InputDecoration(

                                      hintText: "₹",

                                      filled: true,

                                      fillColor:

                                      isSelected

                                          ? theme.cardColor

                                          : Colors.grey
                                          .withOpacity(
                                        .1,
                                      ),

                                      contentPadding:
                                      const EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),

                                      border:
                                      OutlineInputBorder(

                                        borderRadius:
                                        BorderRadius.circular(
                                          12,
                                        ),

                                        borderSide:
                                        BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                customField(

              controller:
              addressController,

              hint:
              "Salon Address",

              icon:
              Icons.location_on,
            ),

            const SizedBox(height: 15),

            sectionTitle(
              "Owner Information",
            ),

            customField(

              controller:
              ownerNameController,

              hint:
              "Owner Name",

              icon:
              Icons.person,
            ),

            customField(

              controller:
              ownerNumberController,

              hint:
              "Owner Mobile Number",

              icon:
              Icons.phone,

              keyboard:
              TextInputType.phone,
              maxLength: 10,

            ),

            const SizedBox(height: 15),

            sectionTitle(
              "Salon Capacity",
            ),

            customField(

              controller:
              totalSeatController,

              hint:
              "Total Seats",

              icon:
              Icons.event_seat,

              keyboard:
              TextInputType.number,
            ),

            customField(

              controller:
              totalBarberController,

              hint:
              "Total Barbers",

              icon:
              Icons.content_cut,

              keyboard:
              TextInputType.number,

              onChanged: (value) {

                final count =
                    int.tryParse(value) ?? 0;

                if (count <= 20) {

                  generateBarbers(value);
                }
              },
            ),

            const SizedBox(height: 20),

            Row(

              mainAxisAlignment:
              MainAxisAlignment
                  .spaceBetween,

              children: [

                Text(

                  "Barber Team",

                  style: TextStyle(

                    color: theme
                        .textTheme
                        .bodyLarge
                        ?.color,

                    fontSize: 22,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                Container(

                  padding:
                  const EdgeInsets
                      .symmetric(

                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration:
                  BoxDecoration(

                    color:
                    AppColors.primary
                        .withOpacity(
                      .15,
                    ),

                    borderRadius:
                    BorderRadius
                        .circular(
                      30,
                    ),
                  ),

                  child: Text(

                    "${barberNameControllers.length} Barbers",

                    style:
                    const TextStyle(

                      color:
                      AppColors
                          .primary,
                    ),
                  ),
                )
              ],
            ),

            const SizedBox(height: 15),

            if (barberNameControllers
            .isEmpty)

        Container(

        height: 120,

        decoration:
        BoxDecoration(

          color:
          theme.cardColor,

          borderRadius:
          BorderRadius
              .circular(
            20,
          ),
        ),

        child: const Center(

          child: Text(

            "Enter total barbers above",

          ),
        ),
      ),

                ListView.builder(

                  shrinkWrap: true,

                  physics:
                  const NeverScrollableScrollPhysics(),

                  itemCount:
                  barberNameControllers.length,

                  itemBuilder:
                      (context, index) {

                    return Container(

                      margin:
                      const EdgeInsets.only(
                        bottom: 15,
                      ),

                      padding:
                      const EdgeInsets.all(
                        16,
                      ),

                      decoration:
                      BoxDecoration(

                        color:
                        theme.cardColor,

                        borderRadius:
                        BorderRadius.circular(
                          22,
                        ),

                        boxShadow: [

                          BoxShadow(

                            color: Colors.black
                                .withOpacity(
                              .04,
                            ),

                            blurRadius: 8,
                          )
                        ],
                      ),

                      child: Column(

                        children: [

                          Row(

                            children: [

                              GestureDetector(

                                onTap: () {

                                  pickBarberImage(
                                    index,
                                  );
                                },

                                child:
                                CircleAvatar(

                                  radius: 36,

                                  backgroundColor:
                                  AppColors
                                      .primary,

                                  backgroundImage:

                                  barberImages[
                                  index] !=
                                      null

                                      ? FileImage(

                                    barberImages[
                                    index]!,
                                  )

                                      : null,

                                  child:
                                  barberImages[
                                  index] ==
                                      null

                                      ? const Icon(

                                    Icons
                                        .person,

                                    color: Colors
                                        .black,
                                  )

                                      : null,
                                ),
                              ),

                              const SizedBox(
                                width: 15,
                              ),

                              Expanded(

                                child: Text(

                                  "Barber ${index + 1}",

                                  style:
                                  TextStyle(

                                    color: theme
                                        .textTheme
                                        .bodyLarge
                                        ?.color,

                                    fontSize:
                                    18,

                                    fontWeight:
                                    FontWeight
                                        .bold,
                                  ),
                                ),
                              ),

                              IconButton(

                                onPressed: () {

                                  removeBarber(
                                    index,
                                  );
                                },

                                icon:
                                const Icon(

                                  Icons
                                      .delete,

                                  color:
                                  Colors.red,
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 15,
                          ),

                          customField(

                            controller:
                            barberNameControllers[
                            index],

                            hint:
                            "Barber Name",

                            icon:
                            Icons.person,
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 15),

                GestureDetector(

                  onTap: () {

                    barberNameControllers.add(
                      TextEditingController(),
                    );

                    barberImages.add(null);

                    totalBarberController
                        .text =
                        barberNameControllers
                            .length
                            .toString();

                    setState(() {});
                  },

                  child: Container(

                    height: 58,

                    decoration:
                    BoxDecoration(

                      borderRadius:
                      BorderRadius.circular(
                        18,
                      ),

                      border: Border.all(
                        color:
                        AppColors.primary,
                      ),
                    ),

                    child: const Row(

                      mainAxisAlignment:
                      MainAxisAlignment
                          .center,

                      children: [

                        Icon(

                          Icons.add,

                          color:
                          AppColors.primary,
                        ),

                        SizedBox(width: 8),

                        Text(

                          "Add Barber",

                          style: TextStyle(

                            color:
                            AppColors.primary,

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 120),
              ],
            ),
        ),
        ),

          if (isUploading)

            Container(

              color:
              Colors.black.withOpacity(
                .45,
              ),

              child: const Center(

                child:
                CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget sectionTitle(
      String title,
      ) {

    return Padding(

      padding: const EdgeInsets.only(
        bottom: 15,
      ),

      child: Text(

        title,

        style: const TextStyle(

          fontSize: 22,

          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget customField({

    required TextEditingController
    controller,

    required String hint,

    required IconData icon,

    TextInputType keyboard =
        TextInputType.text,

    Function(String)? onChanged,
    int? maxLength,

  }) {

    return Padding(

      padding: const EdgeInsets.only(
        bottom: 15,
      ),

      child: TextFormField(

        maxLength: maxLength,

        controller: controller,

        keyboardType: keyboard,

        onChanged: onChanged,

        validator: (value) {

          if (value == null ||
              value.trim().isEmpty) {

            return "Required";
          }

          if (keyboard == TextInputType.phone &&
              value!.length != 10) {

            return "Enter valid 10 digit mobile number";
          }

          return null;
        },

        inputFormatters:

        keyboard == TextInputType.phone

            ? [

          FilteringTextInputFormatter
              .digitsOnly,

          LengthLimitingTextInputFormatter(
            maxLength ?? 10,
          ),
        ]

            : null,

        decoration: InputDecoration(

          hintText: hint,

          prefixIcon: Icon(icon),

          filled: true,

          fillColor:
          Theme.of(context).cardColor,

          border:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(
              18,
            ),

            borderSide:
            BorderSide.none,
          ),

          enabledBorder:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(
              18,
            ),

            borderSide:
            BorderSide.none,
          ),

          focusedBorder:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(
              18,
            ),

            borderSide:
            const BorderSide(
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> uploadShop() async {

    if (!formKey.currentState!.validate()) {
      return;
    }

    if (shopImage == null) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Please select salon image",
          ),
        ),
      );

      return;
    }

    if (barberNameControllers.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Add at least one barber",
          ),
        ),
      );

      return;
    }

    if (selectedServices.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Please select at least one service",
          ),
        ),
      );

      return;
    }

    for (var service
    in selectedServices) {

      if (service
          .priceController.text
          .trim()
          .isEmpty) {

        ScaffoldMessenger.of(context)
            .showSnackBar(

          SnackBar(

            content: Text(

              "Enter price for ${service.serviceName}",
            ),
          ),
        );

        return;
      }
    }

    for (int i = 0;
    i < barberNameControllers.length;
    i++) {

      if (barberNameControllers[i]
          .text
          .trim()
          .isEmpty) {

        ScaffoldMessenger.of(context)
            .showSnackBar(

          SnackBar(
            content: Text(
              "Enter Barber ${i + 1} name",
            ),
          ),
        );

        return;
      }

      if (barberImages[i] == null) {

        ScaffoldMessenger.of(context)
            .showSnackBar(

          SnackBar(
            content: Text(
              "Select Barber ${i + 1} image",
            ),
          ),
        );

        return;
      }
    }

    List<String> serviceData = [];

    for (var service in selectedServices) {

      serviceData.add(

        "${service.serviceId}:${service.priceController.text}",
      );
    }



    try {

      setState(() {

        isUploading = true;
      });

      var request =
      http.MultipartRequest(

        "POST",

        Uri.parse(

          "https://verifyrealestateandservices.in/saloon/insert_shop_api.php",
        ),
      );

      /// SHOP DETAILS

      request.fields["shop_name"] =
          shopNameController.text.trim();

      request.fields["gender"] =
          selectedGender;

      request.fields["starting_price"] =
          startingPriceController.text.trim();

      request.fields["address"] =
          addressController.text.trim();

      request.fields["shop_owner_name"] =
          ownerNameController.text.trim();

      request.fields["shop_owner_number"] =
          ownerNumberController.text.trim();

      request.fields[
      "total_numer_of_seat"] =
          totalSeatController.text.trim();

      request.fields[
      "total_number_of_barbar"] =
          totalBarberController.text.trim();

      request.fields["category"] =
          serviceData.join(",");

      /// SHOP IMAGE

      request.files.add(

        await http.MultipartFile
            .fromPath(

          "shop_image",

          shopImage!.path,
        ),
      );

      /// BARBER NAMES

      for (int i = 0;
      i < barberNameControllers.length;
      i++) {

        request.fields[
        "barbar_name[$i]"
        ] =
            barberNameControllers[i]
                .text
                .trim();
      }

      /// BARBER IMAGES

      for (var image
      in barberImages) {

        if (image != null) {

          request.files.add(

            await http.MultipartFile
                .fromPath(

              "barbar_images[]",

              image.path,
            ),
          );
        }
      }

      print(request.fields);

      final response =
      await request.send();

      final responseBody =

      await response.stream
          .bytesToString();

     print(responseBody);

      final data =
      jsonDecode(responseBody);

      if (response.statusCode == 200) {

        if (mounted) {

          showDialog(

            context: context,

            barrierDismissible:
            false,

            builder: (_) {

              return AlertDialog(

                shape:
                RoundedRectangleBorder(

                  borderRadius:
                  BorderRadius.circular(
                    20,
                  ),
                ),

                title: const Row(

                  children: [

                    Icon(

                      Icons.check_circle,

                      color: Colors.green,
                    ),

                    SizedBox(width: 10),

                    Text(
                      "Success",
                    ),
                  ],
                ),

                content: const Text(

                  "Salon shop created successfully.",
                ),

                actions: [

                  TextButton(

                    onPressed: () {

                      Navigator.pop(
                        context,
                      );

                      Navigator.pop(
                        context,
                      );
                    },

                    child:
                    const Text("OK"),
                  ),
                ],
              );
            },
          );
        }

      } else {

        throw Exception(

          data["message"] ??

              "Failed to create shop",
        );
      }

    } catch (e) {

      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(

          SnackBar(
            content: Text(
              e.toString(),
            ),
          ),
        );
      }

    } finally {

      if (mounted) {

        setState(() {

          isUploading = false;
        });
      }
    }
  }
}