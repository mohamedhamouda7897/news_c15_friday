import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c15_friday/screens/bloc/cubit.dart';
import 'package:news_c15_friday/screens/bloc/states.dart';
import 'package:news_c15_friday/screens/widgets/card_item.dart';

class NewsWidget extends StatelessWidget {
  NewsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        return Expanded(
          child: ListView.builder(
            itemBuilder: (context, index) {
              return CardItem(
                article: HomeCubit.get(
                  context,
                ).newsResponse?.articles?[index],
              );
            },
            itemCount: HomeCubit.get(context).newsResponse?.totalResults ?? 0,
          ),
        );
      },
    );
  }
}
