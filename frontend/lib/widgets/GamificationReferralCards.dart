import 'package:flutter/material.dart';

class Referral {
  final String name;
  final String timeAgo;
  final int reward;

  Referral({required this.name, required this.timeAgo, required this.reward});
}

class GamificationReferralCards extends StatelessWidget {
  final int index;
  final Referral referral;

  const GamificationReferralCards({Key? key, required this.index, required this.referral})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blueAccent,
          child: Text(
            index.toString(),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          referral.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(referral.timeAgo),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.card_giftcard, color: Colors.orange),
            const SizedBox(width: 4),
            Text(
              "+${referral.reward}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReferralPage extends StatelessWidget {
  final List<Referral> referrals = [
    Referral(name: "Zayd M.", timeAgo: "1 day ago", reward: 50),
    Referral(name: "Suleiman M.", timeAgo: "2 days ago", reward: 50),
    Referral(name: "Hafsa A.", timeAgo: "5 days ago", reward: 50),
    Referral(name: "Hussein A.", timeAgo: "1 week ago", reward: 50),
    Referral(name: "Yusuf A.", timeAgo: "2 weeks ago", reward: 50),
    Referral(name: "Aaliyah O.", timeAgo: "2 weeks ago", reward: 50),
    Referral(name: "Amira O.", timeAgo: "1 month ago", reward: 50),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Referrals (7)"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: referrals.length,
        itemBuilder: (context, index) {
          return GamificationReferralCards(index: index + 1, referral: referrals[index]);
        },
      ),
    );
  }
}
