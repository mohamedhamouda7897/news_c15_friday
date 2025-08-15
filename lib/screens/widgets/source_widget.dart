import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:news_c15_friday/repository/home_repo_impl.dart';
import 'package:news_c15_friday/screens/bloc/cubit.dart';
import 'package:news_c15_friday/screens/bloc/states.dart';

import 'news_widget.dart';

class SourceWidget extends StatelessWidget {
  String catId;

  SourceWidget({super.key, required this.catId});

  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      child: BlocProvider<HomeCubit>(
        create: (context) => HomeCubit( HomeLocalRepoImpl())..getSources(catId),
        child: BlocConsumer<HomeCubit, HomeStates>(
          listener: (context, state) {
            if( state is GetSourcesLoadingState || state is GetNewsLoadingState ){
              context.loaderOverlay.show();
            }else{
              context.loaderOverlay.hide();
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                DefaultTabController(
                  initialIndex: HomeCubit.get(context).currentIndex,
                  length:
                      HomeCubit.get(context).sourcesResponse?.sources?.length ??
                      0,
                  child: TabBar(
                    onTap: (value) {
                      HomeCubit.get(context).selectSource(value);
                    },
      
                    isScrollable: true,
                    dividerColor: Colors.transparent,
                    indicatorColor: Colors.black,
                    padding: EdgeInsets.zero,
                    tabAlignment: TabAlignment.start,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.black45,
                    tabs:
                        HomeCubit.get(context).sourcesResponse?.sources
                            ?.map((e) => Tab(text: e.name))
                            .toList() ??
                        [],
                  ),
                ),
                NewsWidget(),
              ],
            );
          },
        ),
      ),
    );
  }
}
