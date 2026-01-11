import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:counsellor_anna/features/chat/presentation/counsellor_chat_list_screen.dart';

class CounsellorMessagesScreen extends ConsumerWidget {
  const CounsellorMessagesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const CounsellorChatListScreen();
  }
}
