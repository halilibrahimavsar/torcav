import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../bloc/security_bloc.dart';
import '../widgets/dns_security_card.dart';

/// The DNS check on its own, for people who came for exactly that. The same
/// card sits in the Security Center among the rest.
class DnsTestPage extends StatelessWidget {
  const DnsTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SecurityBloc>()..add(SecurityStarted()),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(context.l10n.toolDnsTest)),
        body: BlocBuilder<SecurityBloc, SecurityState>(
          builder:
              (context, state) => ListView(
                padding: EdgeInsets.fromLTRB(
                  24,
                  8,
                  24,
                  32 + MediaQuery.viewPaddingOf(context).bottom,
                ),
                children: [DnsSecurityCard(state: state)],
              ),
        ),
      ),
    );
  }
}
