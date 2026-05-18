import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/forge_controller.dart';

class ForgeScreen extends StatelessWidget {
  const ForgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final forge = Get.find<ForgeController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("FORGE: 30-DAY PROTOCOL", style: GoogleFonts.bebasNeue(color: AppColors.primary, letterSpacing: 1.5)),
        centerTitle: true,
      ),
      body: Obx(() {
        if (forge.isSyncing.value) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        }

        if (forge.masterProtocol.isEmpty) {
          return _buildSyncRequired(forge);
        }

        return _buildProtocolView(forge);
      }),
    );
  }

  Widget _buildSyncRequired(ForgeController forge) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.sync_problem, color: Colors.white24, size: 60),
            const SizedBox(height: 20),
            Text("PROTOCOL DATA MISSING", style: GoogleFonts.bebasNeue(color: Colors.white, fontSize: 24)),
            const SizedBox(height: 10),
            const Text("Initialize Cortex Neural Sync to generate your 30-day elite strategy.", 
              textAlign: TextAlign.center, style: TextStyle(color: Colors.white54)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => forge.initializeNeuralSync(),
              child: const Text("INITIALIZE SYNC"),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildProtocolView(ForgeController forge) {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: 30,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        int dayNum = index + 1;
        bool isCurrent = forge.currentDay.value == dayNum;
        
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isCurrent ? AppColors.primary.withValues(alpha: 0.1) : AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isCurrent ? AppColors.primary : AppColors.border),
          ),
          child: ExpansionTile(
            title: Text("DAY $dayNum", style: GoogleFonts.bebasNeue(color: isCurrent ? AppColors.primary : Colors.white70, fontSize: 22)),
            subtitle: Text(isCurrent ? "ACTIVE PROTOCOL" : "SCHEDULED", style: TextStyle(color: isCurrent ? AppColors.primary : Colors.white24, fontSize: 10)),
            children: [
              _buildDayDetails(dayNum, forge),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDayDetails(int dayNum, ForgeController forge) {
    final trainingList = forge.masterProtocol['training'] as List;
    final dietList = forge.masterProtocol['diet'] as List;
    
    final dayTrain = trainingList.firstWhere((d) => d['day'] == dayNum, orElse: () => null);
    final dayDiet = dietList.firstWhere((d) => d['day'] == dayNum, orElse: () => null);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("TRAINING: ${dayTrain?['protocol_name'] ?? 'Rest'}", style: GoogleFonts.bebasNeue(color: AppColors.primary)),
          const SizedBox(height: 8),
          ...(dayTrain?['exercises'] as List? ?? []).map((ex) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text("• ${ex['name']} | ${ex['sets']}x${ex['reps']}", style: const TextStyle(color: Colors.white70, fontSize: 13)),
          )),
          const Divider(color: Colors.white12, height: 24),
          Text("FUEL PLAN", style: GoogleFonts.bebasNeue(color: Colors.blueAccent)),
          const SizedBox(height: 8),
          _mealRow("B", dayDiet?['meals']?['breakfast']),
          _mealRow("L", dayDiet?['meals']?['lunch']),
          _mealRow("D", dayDiet?['meals']?['dinner']),
          _mealRow("S", dayDiet?['meals']?['snack']),
        ],
      ),
    );
  }

  Widget _mealRow(String label, String? meal) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text("[$label] ", style: const TextStyle(color: Colors.white24, fontWeight: FontWeight.bold)),
          Expanded(child: Text(meal ?? "Standard Fuel", style: const TextStyle(color: Colors.white70, fontSize: 13))),
        ],
      ),
    );
  }
}
