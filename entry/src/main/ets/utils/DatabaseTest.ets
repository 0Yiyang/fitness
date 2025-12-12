// import { relationalStore } from '@kit.ArkData'
// import { CheckIn } from '../model/UserProfile'
//
// export class DatabaseTest {
//   private static rdbStore: relationalStore.RdbStore | null = null
//
//   // 测试数据库连接和基本操作
//   static async testDatabase(context: object): Promise<boolean> {
//     try {
//       console.info('开始数据库测试...')
//
//       // 获取数据库实例
//       DatabaseTest.rdbStore = await relationalStore.getRdbStore(context, {
//         name: 'checkIn.db',
//         securityLevel: relationalStore.SecurityLevel.S1
//       })
//
//       // 创建表
//       await DatabaseTest?.rdbStore?.executeSql(`
//         CREATE TABLE IF NOT EXISTS check_in (
//           id INTEGER PRIMARY KEY AUTOINCREMENT,
//           sportType TEXT,
//           duration INTEGER,
//           checkInTime TEXT
//         )
//       `)
//
//       console.info('数据库表创建成功')
//
//       // 插入测试数据
//       const testData = {
//         sportType: '跑步',
//         duration: 30,
//         checkInTime: new Date().toLocaleString()
//       }
//
//       const insertResult = await DatabaseTest.rdbStore.insert('check_in', testData)
//       console.info('测试数据插入成功，ID:', insertResult)
//
//       // 查询数据
//       const resultSet = await DatabaseTest.rdbStore.query('check_in', ['*'])
//       if (resultSet) {
//         let count = 0
//         while (resultSet.goToNextRow()) {
//           count++
//         }
//         resultSet.close()
//         console.info('查询到', count, '条记录')
//       }
//
//       console.info('数据库测试完成')
//       return true
//
//     } catch (error) {
//       console.error('数据库测试失败:', error)
//       return false
//     }
//   }
//
//   // 清理测试数据
//   static async cleanupTestData(): Promise<void> {
//     try {
//       if (DatabaseTest.rdbStore) {
//         await DatabaseTest.rdbStore.executeSql('DELETE FROM check_in')
//         console.info('测试数据清理完成')
//       }
//     } catch (error) {
//       console.error('清理测试数据失败:', error)
//     }
//   }
// }
