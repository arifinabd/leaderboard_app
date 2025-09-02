import 'package:flutter/material.dart';

class FilterSummer extends StatelessWidget {
  const FilterSummer({super.key});

  @override
  Widget build(BuildContext context) {
    String selected = "Januari - Maret 2024";

    final List<Map<String, String>> periods = [
      {"label": "All Time"},
      {"label": "Januari - Maret 2024", "subtitle": "Current Season"},
      {"label": "Oktober - Desember 2023"},
      {"label": "Juli - Agustus 2023"},
    ];

    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(50),
          topRight: Radius.circular(50),
        ),
      ),
      child: StatefulBuilder(
        builder: (context, setState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Periode",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...periods.map(
                  (period) => Column(
                    children: [
                      RadioListTile<String>(
                        value: period["label"]!,
                        groupValue: selected,
                        onChanged: (val) {
                          setState(() => selected = val!);
                        },
                        activeColor: const Color(0xFF7B61FF),
                        title: Text(period["label"]!),
                        subtitle: period["subtitle"] != null
                            ? Text(
                                period["subtitle"]!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              )
                            : null,
                      ),
                      const Divider(height: 0),
                    ],
                  ),
                ),

                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7B61FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      Navigator.pop(context, selected);
                    },
                    child: const Text(
                      "Terapkan",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
