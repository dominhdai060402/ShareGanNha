import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PhoneSignInScreen extends StatefulWidget {
  const PhoneSignInScreen({super.key});

  @override
  State<PhoneSignInScreen> createState() => _PhoneSignInScreenState();
}

class _PhoneSignInScreenState extends State<PhoneSignInScreen> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  bool _isSendingOtp = false;
  bool _isVerifyingOtp = false;
  String? _errorMessage;
  bool _otpSent = false;

  Future<void> _sendOtp() async {
    setState(() {
      _isSendingOtp = true;
      _errorMessage = null;
    });

    try {
      final phone = _phoneController.text.trim();
      if (phone.isEmpty) {
        throw Exception('Vui lòng nhập số điện thoại.');
      }

      await Supabase.instance.client.auth.signInWithOtp(
        phone: phone,
      );

      setState(() {
        _otpSent = true;
      });
    } catch (error) {
      setState(() {
        _errorMessage = error.toString();
      });
    } finally {
      setState(() {
        _isSendingOtp = false;
      });
    }
  }

  Future<void> _verifyOtp() async {
    setState(() {
      _isVerifyingOtp = true;
      _errorMessage = null;
    });

    try {
      final phone = _phoneController.text.trim();
      final otp = _otpController.text.trim();
      if (phone.isEmpty || otp.isEmpty) {
        throw Exception('Vui lòng nhập số điện thoại và mã OTP.');
      }

      await Supabase.instance.client.auth.verifyOTP(
        phone: phone,
        token: otp,
        type: OtpType.sms,
      );

      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => const SignedInScreen(),
        ),
      );
    } catch (error) {
      setState(() {
        _errorMessage = error.toString();
      });
    } finally {
      setState(() {
        _isVerifyingOtp = false;
      });
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng nhập bằng số điện thoại'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Nhập số điện thoại để nhận mã OTP.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Số điện thoại',
                hintText: '+84 912 345 678',
              ),
            ),
            const SizedBox(height: 16),
            if (_otpSent) ...[
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Mã OTP',
                  hintText: '123456',
                ),
              ),
              const SizedBox(height: 16),
            ],
            if (_errorMessage != null) ...[
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 16),
            ],
            if (_otpSent) ...[
              ElevatedButton(
                onPressed: _isVerifyingOtp ? null : _verifyOtp,
                child: _isVerifyingOtp
                    ? const CircularProgressIndicator()
                    : const Text('Xác thực OTP'),
              ),
              const SizedBox(height: 16),
            ],
            ElevatedButton(
              onPressed: _isSendingOtp ? null : _sendOtp,
              child: _isSendingOtp
                  ? const CircularProgressIndicator()
                  : Text(_otpSent ? 'Gửi lại OTP' : 'Gửi OTP'),
            ),
          ],
        ),
      ),
    );
  }
}

class SignedInScreen extends StatelessWidget {
  const SignedInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chào mừng'),
      ),
      body: const Center(
        child: Text('Bạn đã đăng nhập thành công!'),
      ),
    );
  }
}
