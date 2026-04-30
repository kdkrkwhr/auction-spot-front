// 백엔드 연동 전 사용하는 목업 데이터
// 백엔드 완성 후 각 feature의 repository로 교체

class MockItem {
  final int id;
  final String title;
  final String description;
  final List<String> images;
  final String category;
  final int startPrice;
  final int? instantPrice;
  final String status;
  final int queueOrder;
  final String sellerNickname;

  const MockItem({
    required this.id,
    required this.title,
    required this.description,
    required this.images,
    required this.category,
    required this.startPrice,
    this.instantPrice,
    required this.status,
    required this.queueOrder,
    required this.sellerNickname,
  });
}

class MockBid {
  final String bidderNickname;
  final int price;
  final DateTime createdAt;

  const MockBid({
    required this.bidderNickname,
    required this.price,
    required this.createdAt,
  });
}

class MockChatRoom {
  final int id;
  final String itemTitle;
  final String itemImage;
  final String partnerNickname;
  final String lastMessage;
  final DateTime lastMessageAt;
  final int unreadCount;
  final DateTime closedAt;

  const MockChatRoom({
    required this.id,
    required this.itemTitle,
    required this.itemImage,
    required this.partnerNickname,
    required this.lastMessage,
    required this.lastMessageAt,
    required this.unreadCount,
    required this.closedAt,
  });
}

// 목업 데이터 정의
final mockItems = [
  MockItem(
    id: 1,
    title: '아이폰 14 128GB 블루',
    description: '1년 사용했습니다. 케이스 항상 끼워서 외관 깨끗합니다.',
    images: ['https://picsum.photos/seed/item1/400/400'],
    category: '전자기기',
    startPrice: 500000,
    instantPrice: 700000,
    status: 'waiting',
    queueOrder: 1,
    sellerNickname: '서초동판매왕',
  ),
  MockItem(
    id: 2,
    title: '나이키 에어맥스 270 270mm',
    description: '두 번 신었습니다. 박스 있습니다.',
    images: ['https://picsum.photos/seed/item2/400/400'],
    category: '의류·잡화',
    startPrice: 50000,
    instantPrice: null,
    status: 'waiting',
    queueOrder: 2,
    sellerNickname: '운동화러버',
  ),
  MockItem(
    id: 3,
    title: '다이슨 에어랩 완전체',
    description: '6개월 사용. 모든 헤드 포함. 정품 보증서 있습니다.',
    images: ['https://picsum.photos/seed/item3/400/400'],
    category: '뷰티·헬스',
    startPrice: 300000,
    instantPrice: 450000,
    status: 'active',
    queueOrder: 3,
    sellerNickname: '미용고수',
  ),
  MockItem(
    id: 4,
    title: '레고 테크닉 포르쉐 911 미개봉',
    description: '선물 받은 건데 저한테는 필요 없어서 판매합니다.',
    images: ['https://picsum.photos/seed/item4/400/400'],
    category: '취미·게임',
    startPrice: 80000,
    instantPrice: null,
    status: 'waiting',
    queueOrder: 4,
    sellerNickname: '레고마니아',
  ),
  MockItem(
    id: 5,
    title: '갤럭시 버즈2 프로 화이트',
    description: '이어팁 교체해서 위생적으로 사용했습니다.',
    images: ['https://picsum.photos/seed/item5/400/400'],
    category: '전자기기',
    startPrice: 80000,
    instantPrice: 130000,
    status: 'waiting',
    queueOrder: 5,
    sellerNickname: '갤럭시유저',
  ),
];

final mockBids = [
  MockBid(
    bidderNickname: '입찰왕',
    price: 340000,
    createdAt: DateTime.now().subtract(const Duration(seconds: 45)),
  ),
  MockBid(
    bidderNickname: '서초쇼핑',
    price: 320000,
    createdAt: DateTime.now().subtract(const Duration(minutes: 2)),
  ),
  MockBid(
    bidderNickname: '득템러',
    price: 310000,
    createdAt: DateTime.now().subtract(const Duration(minutes: 3)),
  ),
];

final mockChatRooms = [
  MockChatRoom(
    id: 1,
    itemTitle: '아이폰 14 128GB 블루',
    itemImage: 'https://picsum.photos/seed/item1/400/400',
    partnerNickname: '서초동판매왕',
    lastMessage: '내일 오후 2시에 서초역 가능하세요?',
    lastMessageAt: DateTime.now().subtract(const Duration(minutes: 5)),
    unreadCount: 2,
    closedAt: DateTime.now().add(const Duration(hours: 20)),
  ),
];
