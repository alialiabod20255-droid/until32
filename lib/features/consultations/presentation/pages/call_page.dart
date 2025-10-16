import 'package:flutter/material.dart';

class CallPage extends StatelessWidget {
  final String callID;
  final String doctorID;
  final String patientID;
  final bool isDoctor;
  final String userName;

  const CallPage({
    super.key,
    required this.callID,
    required this.doctorID,
    required this.patientID,
    required this.isDoctor,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    final userID = isDoctor ? doctorID : patientID;

    bool isMute = false; // حالة الميكروفون (يمكن جعلها stateful إذا أردت)
    bool isSpeakerOn = true; // حالة السماعات

    return Scaffold(
      backgroundColor: Colors.black, // خلفية سوداء لشبه الشاشة الكاملة
      appBar: AppBar(
        title: Text('مكالمة مع $userName'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.call_end, color: Colors.red),
            onPressed: () {
              Navigator.pop(context); // العودة للصفحة السابقة
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // خلفية وهمية للفيديو (صورة أو لون متدرج)
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.blue, Colors.indigo],
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.video_call,
                      size: 150,
                      color: Colors.white70,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'مكالمة فيديو نشطة',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'القناة: $callID', // عرض callID
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // أزرار التحكم في الأسفل
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // زر الميكروفون
                    FloatingActionButton(
                      heroTag: 'mute',
                      onPressed: () {
                        // يمكن إضافة logic هنا إذا أردت (مثل تغيير الحالة)
                        isMute = !isMute;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(isMute ? 'الميكروفون مُكتّم' : 'الميكروفون مُفعّل'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Icon(isMute ? Icons.mic_off : Icons.mic),
                    ),
                    // زر السماعات
                    FloatingActionButton(
                      heroTag: 'speaker',
                      onPressed: () {
                        isSpeakerOn = !isSpeakerOn;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(isSpeakerOn ? 'السماعات مُفعّلة' : 'السماعات مُكتّمة'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Icon(isSpeakerOn ? Icons.volume_up : Icons.volume_off),
                    ),
                    // زر إنهاء المكالمة
                    FloatingActionButton(
                      heroTag: 'end',
                      backgroundColor: Colors.red,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(Icons.call_end),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}