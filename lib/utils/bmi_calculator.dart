// Add your BMI calculator logic here or update as needed.

class BMICalculator {
  static double calculateBMI(double weight, double height) {
    if (weight <= 0 || height <= 0) return 0;
    // height is expected in cm, convert to meters
    final heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  static String getBMICategory(double bmi) {
    if (bmi < 18.5) return "Kurus";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Gemuk";
    return "Obesitas";
  }
}