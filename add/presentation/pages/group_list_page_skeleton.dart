import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class GroupListPageSkeleton extends StatelessWidget {
  const GroupListPageSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Shimmer(
          child: Container(
            width: double.infinity,
            height: 60,

            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        SizedBox(height: 20),
        ListView.builder(
          itemCount: 6,
          itemBuilder: (context, index) {
            return Column(
              children: [
                Shimmer(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppPallete.borderColor),
                      borderRadius: AppBorders.roundedContainer,
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: Colors.black12,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Container(
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.black12,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: Colors.black12,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 8),
              ],
            );
          },
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
        ),
      ],
    );
  }
}
