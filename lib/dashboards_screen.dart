// dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import 'userProvider.dart';
import 'field_editor.dart';
import 'auth_screen.dart';
import 'theme_provider.dart';
import 'image_picker_widget.dart';
import 'transactions_screen.dart';
import 'loans_screen.dart';
import 'beneficiaries_screen.dart';

class DashboardsScreen extends StatefulWidget {
  const DashboardsScreen({super.key});

  @override
  State<DashboardsScreen> createState() => _DashboardsScreenState();
}

class _DashboardsScreenState extends State<DashboardsScreen> {
  int _currentIndex = 0;

  void _navigateToTransactions(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TransactionsScreen()),
    );
  }

  void _navigateToLoans(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoansScreen()),
    );
  }

  void _navigateToBeneficiaries(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BeneficiariesScreen()),
    );
  }

  

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return Scaffold(
          body: IndexedStack(
            index: _currentIndex,
            children: [
              _buildDashboardPage(userProvider, context),
              _buildAccountPage(userProvider, context),
            ],
          ),
          bottomNavigationBar: Container(
            height: 60,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color.fromRGBO(4, 2, 104, 1),
                  Color.fromRGBO(20, 16, 180, 1),
                ],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.dashboard, 'Home', 0),
                _buildNavItem(Icons.history, 'Transactions', 1),
                _buildNavItem(Icons.account_balance, 'Loans', 2),
                _buildNavItem(Icons.people, 'Beneficiaries', 3),
                _buildNavItem(Icons.person, 'Account', 4),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    return GestureDetector(
      onTap: () {
        if (index == 1) {
          _navigateToTransactions(context);
        } else if (index == 2) {
          _navigateToLoans(context);
        } else if (index == 3) {
          _navigateToBeneficiaries(context);
        } else if (index == 4) {
          setState(() => _currentIndex = 1); // Account page
        } else {
          setState(() => _currentIndex = index);
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: _currentIndex == index ? Colors.white : Colors.white60,
          ),
          Text(
            label,
            style: TextStyle(
              color: _currentIndex == index ? Colors.white : Colors.white60,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardPage(UserProvider userProvider, BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  // Header section with gradient background
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.fromRGBO(4, 2, 104, 1),
                          Color.fromRGBO(20, 16, 180, 1),
                          Color.fromRGBO(4, 2, 104, 1),
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 44),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Welcome message with user name
                              Expanded(
                                child: Text(
                                  'Welcome ${userProvider.displayName}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              
                              // User avatar
                              Consumer<UserProvider>(
                                builder: (context, userProvider, child) {
                                  return ImagePickerWidget(
                                    currentImagePath: userProvider.user.imagePath,
                                    onImagePicked: (imageFile) {
                                      if (imageFile != null) {
                                        userProvider.updateUserDetail({
                                          'type': 'image',
                                          'data': imageFile.path,
                                        });
                                      }
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'My Cards',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 20),
                          
                          // Credit Card
                          Center(
                            child: Container(
                              height: 223,
                              width: 317,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color.fromRGBO(237, 33, 217, 1),
                                    Color.fromRGBO(151, 13, 217, 1),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 31.0, right: 21),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 25),
                                    const Text(
                                      'SuperBank',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        fontFamily: 'Montserrat',
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Transform.rotate(
                                          angle: 90 * pi / 180,
                                          child: const Icon(
                                            Icons.wifi_outlined,
                                            color: Colors.white54,
                                            size: 35,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 58.01),
                                    const Text(
                                      '0987 6543 2100 0000',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    const Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '11/16',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Icon(
                                          Icons.credit_card,
                                          color: Colors.white,
                                          size: 26,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 25),
                          
                          // Balance and actions
                          Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Balance',
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                    SizedBox(height: 7),
                                    Text(
                                      '\$5,640.00',
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              IconMint(
                                theIcon: const Icon(
                                  Icons.history_outlined,
                                  size: 20.5,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 10),
                              IconMint(
                                theIcon: const Icon(
                                  Icons.transfer_within_a_station,
                                  size: 20.5,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: _buildActionButton(
                                  icon: Icons.history,
                                  label: 'Transactions',
                                  onTap: () => _navigateToTransactions(context),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: _buildActionButton(
                                  icon: Icons.account_balance,
                                  label: 'Loans',
                                  onTap: () => _navigateToLoans(context),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: _buildActionButton(
                                  icon: Icons.people,
                                  label: 'Beneficiaries',
                                  onTap: () => _navigateToBeneficiaries(context),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                  
                  // Transaction list with rounded top
                  Expanded(
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(25),
                        ),
                        color: Color.fromRGBO(4, 2, 104, 1),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 23, right: 30, top: 20, bottom: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Container(
                                height: 3,
                                width: 85.93,
                                decoration: const BoxDecoration(color: Colors.white),
                              ),
                            ),
                            const SizedBox(height: 18.05),
                            const Text(
                              'Today',
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 34),
                            const TiledMan(
                              newIcon: Icons.transfer_within_a_station_outlined,
                              amount: '153.00',
                              colorMain: [
                                Color.fromRGBO(247, 158, 27, 1),
                                Color.fromRGBO(255, 95, 0, 1),
                              ],
                              recipient: 'Julian',
                              titleScript: 'Direct Transfer',
                            ),
                            const SizedBox(height: 21),
                            const TiledMan(
                              newIcon: Icons.movie_creation_outlined,
                              colorMain: [
                                Color.fromRGBO(82, 79, 210, 1),
                                Color.fromRGBO(20, 16, 180, 1),
                              ],
                              recipient: 'Online',
                              titleScript: 'Netflix',
                              amount: '-55.00',
                            ),
                            const SizedBox(height: 21),
                            const TiledMan(
                              newIcon: Icons.shopping_bag_outlined,
                              colorMain: [
                                Color.fromRGBO(207, 42, 221, 1),
                                Color.fromRGBO(151, 13, 217, 1),
                              ],
                              recipient: 'Online',
                              titleScript: 'Zara Shopping',
                              amount: '-327.00',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAccountPage(UserProvider userProvider, BuildContext context) {
  return Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.fromRGBO(4, 2, 104, 1),
          Color.fromRGBO(20, 16, 180, 1),
          Color.fromRGBO(4, 2, 104, 1),
        ],
      ),
    ),
    child: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Header
            Row(
              children: [
                Text(
                  'Welcome ${userProvider.displayName}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Consumer<UserProvider>(
                  builder: (context, userProvider, child) {
                    return ImagePickerWidget(
                      currentImagePath: userProvider.user.imagePath,
                      onImagePicked: (imageFile) {
                        if (imageFile != null) {
                          userProvider.updateUserDetail({
                            'type': 'image',
                            'data': imageFile.path,
                          });
                        }
                      },
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 40),
            
            // Account Information Card
            Card(
              color: Colors.white.withOpacity(0.95),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Account Information',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Name Field
                    _buildAccountField(
                      icon: Icons.person,
                      label: 'Full Name',
                      value: userProvider.user.userName ?? 'Not set',
                      onTap: () => _editField(context, userProvider, 'name', 'Name'),
                    ),
                    const SizedBox(height: 16),
                    
                    // Email Field
                    _buildAccountField(
                      icon: Icons.email,
                      label: 'Email Address',
                      value: userProvider.user.email ?? 'Not set',
                      onTap: () => _editField(context, userProvider, 'email', 'Email'),
                    ),
                    const SizedBox(height: 16),
                    
                    // Account Status
                    _buildAccountField(
                      icon: Icons.verified_user,
                      label: 'Account Status',
                      value: 'Active',
                      onTap: null,
                      isEditable: false,
                    ),
                    const SizedBox(height: 16),
                    
                    // Dark Mode Toggle
                    _buildAccountField(
                      icon: Icons.dark_mode,
                      label: 'Dark Mode',
                      value: 'Toggle dark theme',
                      onTap: () {
                        final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
                        themeProvider.toggleTheme();
                      },
                      isEditable: false,
                    ),
                    const SizedBox(height: 30),
                    
                    // Logout Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _showLogoutDialog(context, userProvider),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.logout, color: Colors.white),
                            SizedBox(width: 10),
                            Text(
                              'Logout',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
  Widget _buildAccountField({
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback? onTap,
    bool isEditable = true,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.deepPurple, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            if (isEditable)
              Icon(
                Icons.edit,
                color: Colors.grey[400],
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, UserProvider userProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              userProvider.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const AuthScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _editField(BuildContext context, UserProvider userProvider, String type, String fieldName) {
    String currentValue = type == 'name' 
        ? userProvider.user.userName ?? ''
        : userProvider.user.email ?? '';

    showDialog(
      context: context,
      builder: (context) => FieldEditor(
        fieldName: fieldName,
        initialValue: currentValue,
        fieldIcon: type == 'name' ? Icons.person : Icons.email,
        onSave: (newValue) {
          userProvider.updateUserDetail({
            'type': type,
            'data': newValue,
          });
        },
        validator: type == 'email' 
            ? (value) {
                if (value == null || value.isEmpty) return 'Email cannot be empty';
                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                  return 'Enter a valid email address';
                }
                return null;
              }
            : (value) {
                if (value == null || value.isEmpty) return '$fieldName cannot be empty';
                return null;
              },
      ),
    );
  }
}

class TiledMan extends StatelessWidget {
  final List<Color> colorMain;
  final String titleScript;
  final String recipient;
  final String amount;
  final IconData newIcon;
  
  const TiledMan({
    super.key,
    required this.colorMain,
    required this.recipient,
    required this.titleScript,
    required this.amount,
    required this.newIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        MiniWidget(colorMan: colorMain, theIcon: newIcon),
        const SizedBox(width: 14),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titleScript,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              recipient,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        const Spacer(),
        Text(
          amount.startsWith('-') ? '-\$${amount.substring(1)}' : '\$${amount}',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

class MiniWidget extends StatelessWidget {
  final List<Color> colorMan;
  final IconData theIcon;
  
  const MiniWidget({super.key, required this.colorMan, required this.theIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colorMan,
        ),
      ),
      child: Icon(theIcon, size: 20, color: Colors.white),
    );
  }
}

class IconMint extends StatelessWidget {
  final Icon theIcon;
  
  const IconMint({super.key, required this.theIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: const Color.fromRGBO(82, 79, 210, 1)),
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromRGBO(4, 2, 104, 1),
      ),
      child: theIcon,
    );
  }
}