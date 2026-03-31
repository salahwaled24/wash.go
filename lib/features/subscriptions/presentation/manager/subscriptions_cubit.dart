import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/subscription_entity.dart';

part 'subscriptions_state.dart';

class SubscriptionsCubit extends Cubit<SubscriptionsState> {
  SubscriptionsCubit() : super(SubscriptionsInitial()) {
    _loadData();
  }

  static SubscriptionsCubit get(context) => BlocProvider.of(context);

  List<SubscriptionEntity> _current = [];
  List<SubscriptionEntity> _previous = [];
  
  void _loadData() {
    // Generate dummy data resembling the Figma mocks
    _previous = [
      SubscriptionEntity(
        id: '1',
        title: 'باقة الـ غسيل الرهيبة',
        description: 'وصف للمنتج ووصف تعريفي للباقة وصف للمنتج ووصف تعريفي للباقة',
        imageUrl: 'https://images.unsplash.com/photo-1552930294-6b595f4c2974?ixlib=rb-1.2.1&auto=format&fit=crop&w=200&q=80',
        rating: 4.0,
        dateRange: '1-1-2026',
        remainingWashes: 4,
        isPrevious: true,
      ),
      SubscriptionEntity(
        id: '2',
        title: 'باقة الـ غسيل الرهيبة',
        description: 'وصف للمنتج ووصف تعريفي للباقة وصف للمنتج ووصف تعريفي للباقة',
        imageUrl: 'https://images.unsplash.com/photo-1552930294-6b595f4c2974?ixlib=rb-1.2.1&auto=format&fit=crop&w=200&q=80',
        rating: 4.0,
        dateRange: '1-1-2026',
        remainingWashes: 4,
        isPrevious: true,
      ),
    ];
    
    _current = [
      SubscriptionEntity(
        id: '3',
        title: 'باقة الـ غسيل الرهيبة',
        description: 'وصف للمنتج ووصف تعريفي للباقة وصف للمنتج ووصف تعريفي للباقة',
        imageUrl: 'https://images.unsplash.com/photo-1552930294-6b595f4c2974?ixlib=rb-1.2.1&auto=format&fit=crop&w=200&q=80',
        rating: 4.0,
        dateRange: '1-1-2026',
        remainingWashes: 4,
        isPrevious: false,
        nextAppointment: null, // Shows جدولة الموعد
        schedules: [],
      ),
      SubscriptionEntity(
        id: '4',
        title: 'باقة الـ غسيل الرهيبة',
        description: 'وصف للمنتج ووصف تعريفي للباقة وصف للمنتج ووصف تعريفي للباقة',
        imageUrl: 'https://images.unsplash.com/photo-1552930294-6b595f4c2974?ixlib=rb-1.2.1&auto=format&fit=crop&w=200&q=80',
        rating: 4.0,
        dateRange: '1-1-2026  ',
        remainingWashes: 4,
        isPrevious: false,
        nextAppointment: DateTime(2026, 2, 2, 2, 0), // 2-2-2026 2:00 am
        schedules: [
          WashScheduleEntity(id: 'w1', washNumber: 1, date: '2-2-2026', time: '2:00 am'),
          WashScheduleEntity(id: 'w2', washNumber: 2, date: '2-2-2026', time: '2:00 am'),
          WashScheduleEntity(id: 'w3', washNumber: 3, date: '2-2-2026', time: '2:00 am'),
          WashScheduleEntity(id: 'w4', washNumber: 4, date: '2-2-2026', time: '2:00 am'),
        ],
      ),
    ];
    
    emit(SubscriptionsLoaded(current: _current, previous: _previous));
  }

  void toggleExpand(String id) {
    if (state is SubscriptionsLoaded) {
      final currentState = state as SubscriptionsLoaded;
      final currentList = currentState.current.map((e) {
        if (e.id == id) {
          e.isExpanded = !e.isExpanded;
        }
        return e;
      }).toList();
      emit(SubscriptionsLoaded(current: currentList, previous: currentState.previous));
    }
  }

  void scheduleAppointment(String id, DateTime datetime) {
    if (state is SubscriptionsLoaded) {
      final currentState = state as SubscriptionsLoaded;
      
      final currentList = currentState.current.map((e) {
        if (e.id == id) {
          return SubscriptionEntity(
            id: e.id,
            title: e.title,
            description: e.description,
            imageUrl: e.imageUrl,
            rating: e.rating,
            dateRange: e.dateRange,
            remainingWashes: e.remainingWashes,
            isPrevious: e.isPrevious,
            nextAppointment: datetime,
            isExpanded: false, // Do not expand anymore
            schedules: e.schedules,
          );
        }
        return e;
      }).toList();
      emit(SubscriptionsLoaded(current: currentList, previous: currentState.previous));
    }
  }
}
