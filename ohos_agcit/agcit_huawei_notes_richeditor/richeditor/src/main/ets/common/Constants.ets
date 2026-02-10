export const SNAPSHOT_ID = 'SNAPSHOT_ID'
export const RICH_ID = 'RICH_ID';

// 原色滤镜
export const ORIGIN_COLOR_FILTER: ColorFilter = [
  1, 0, 0, 0, 0,
  0, 1, 0, 0, 0,
  0, 0, 1, 0, 0,
  0, 0, 0, 1, 0
];

// 高亮颜色滤镜
export const HIGHLIGHT_COLOR_FILTER: ColorFilter = [
  0, 0, 0, 0, 1,
  0, 0, 0, 0, 0.5,
  0, 0, 0, 0, 0,
  0, 0, 0, 1, 0
];

// 调色盘选项
export const COLOR_LIST: ResourceColor[] =
  ['#E5000000', '#FF774342', '#FFFFF200', '#FFFF7F27', '#FFED1C24',
    '#FFEF88BE', '#FFA349A4', '#FF00A2E8', '#FF22B14C', '#FF888888'];


// export { RichEditorController } from './src/main/ets/controller/RichEditorController';
//
// export { RichEditorArea } from './src/main/ets/components/RichEditorArea';
//
// export { SNAPSHOT_ID } from './src/main/ets/common/Constants';
//
// export { ChangeRecord } from './src/main/ets/model/ChangeRecord';
//
// export { Note } from './src/main/ets/model/Note';
//
// export { MoreFunction, MORE_ACTION_LIST, ACTION_NAME } from './src/main/ets/model/MoreFunction';
//
// export { SnapShotController } from './src/main/ets/controller/SnapShotController'
//
// export { LazyDataSource } from './src/main/ets/model/LazyDataSource'
