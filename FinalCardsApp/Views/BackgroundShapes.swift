import SwiftUI

struct BackgroundShapes: View {
    var body: some View {
        ZStack {

            // خلفية بيج ناعمة (قريبة جدًا من الصورة)
            Color(red: 255/255, green: 248/255, blue: 237/255)
                .ignoresSafeArea()

            // دائرة كبيرة فاتحة - أعلى يسار
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 247/255, green: 240/255, blue: 255/255),
                            Color(red: 245/255, green: 231/255, blue: 246/255)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .opacity(0.75)
                .frame(width: 260, height: 260)
                .offset(x: -320, y: -210)

            // مثلث خوخي فاتح - أسفل يسار
            TriangleShape()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 255/255, green: 214/255, blue: 188/255),
                            Color(red: 255/255, green: 230/255, blue: 209/255)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .opacity(0.80)
                .frame(width: 300, height: 300)
                .rotationEffect(.degrees(-10))
                .offset(x: -280, y: 260)

            // دائرة صغيرة صفراء فاتحة - يمين تحت (بنفس المسافة تقريبًا)
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 255/255, green: 236/255, blue: 179/255),
                            Color(red: 255/255, green: 244/255, blue: 205/255)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .opacity(0.85)
                .frame(width: 120, height: 120)
                .offset(x: 330, y: 190)
        }
    }
}

// مثلث بسيط نستخدمه في الزاوية اليسرى السفلية
struct TriangleShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.minY))        // أعلى
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))    // يمين
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))    // يسار
            p.closeSubpath()
        }
    }
}

#Preview {
    BackgroundShapes()
}
