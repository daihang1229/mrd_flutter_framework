# 多仓库通信架构图

## 整体架构

```mermaid
graph TD
    subgraph "individual_driver 仓库"
        ID_EM[事件管理器 EventManager]
        ID_EB[事件总线 EventBus]
        ID_ED[事件调度器 EventDispatcher]
        ID_EC[事件协调器 EventCoordinator]
        ID_MEH[地图事件处理器 MapEventHandler]
        ID_TEH[任务事件处理器 TaskEventHandler]
        ID_EL[事件监听器 EventListener]
        ID_CI[通信初始化器 CommunicationInitializer]
        
        ID_CI --> ID_EM
        ID_CI --> ID_EC
        ID_CI --> ID_MEH
        ID_CI --> ID_TEH
        
        ID_EM --> ID_EB
        ID_EM --> ID_ED
        
        ID_EC --> ID_EM
        ID_MEH --> ID_EM
        ID_TEH --> ID_EM
        ID_EL --> ID_EM
    end
    
    subgraph "map_task_mode 仓库"
        MTM_EM[事件管理器 EventManager]
        MTM_EB[事件总线 EventBus]
        MTM_ED[事件调度器 EventDispatcher]
        MTM_EC[事件协调器 EventCoordinator]
        MTM_IDEH[Individual Driver事件处理器]
        MTM_EL[事件监听器 EventListener]
        MTM_CI[通信初始化器 CommunicationInitializer]
        
        MTM_CI --> MTM_EM
        MTM_CI --> MTM_EC
        MTM_CI --> MTM_IDEH
        
        MTM_EM --> MTM_EB
        MTM_EM --> MTM_ED
        
        MTM_EC --> MTM_EM
        MTM_IDEH --> MTM_EM
        MTM_EL --> MTM_EM
    end
    
    %% 通信连接
    ID_EB <-.事件交换.-> MTM_EB
    
    %% 事件流
    APP1[应用层组件] --> ID_EM
    ID_EM --> ID_ED
    ID_ED --> ID_MEH
    ID_ED --> ID_TEH
    
    APP2[应用层组件] --> MTM_EM
    MTM_EM --> MTM_ED
    MTM_ED --> MTM_IDEH
    
    style ID_EB fill:#f9f,stroke:#333,stroke-width:2px
    style MTM_EB fill:#f9f,stroke:#333,stroke-width:2px
```

## 事件流程图

```mermaid
sequenceDiagram
    participant App1 as individual_driver应用
    participant EM1 as individual_driver事件管理器
    participant EB1 as individual_driver事件总线
    participant EB2 as map_task_mode事件总线
    participant EM2 as map_task_mode事件管理器
    participant App2 as map_task_mode应用
    
    App1->>EM1: 1. 发布位置更新事件
    EM1->>EB1: 2. 分发事件
    EB1-->>EB2: 3. 事件交换
    EB2->>EM2: 4. 接收事件
    EM2->>App2: 5. 通知应用层
    App2->>EM2: 6. 发布响应事件
    EM2->>EB2: 7. 分发响应
    EB2-->>EB1: 8. 响应交换
    EB1->>EM1: 9. 接收响应
    EM1->>App1: 10. 通知应用层
```

## 请求-响应模式

```mermaid
sequenceDiagram
    participant App1 as individual_driver应用
    participant EC1 as individual_driver事件协调器
    participant EM1 as individual_driver事件管理器
    participant EB1 as individual_driver事件总线
    participant EB2 as map_task_mode事件总线
    participant EM2 as map_task_mode事件管理器
    participant EC2 as map_task_mode事件协调器
    participant App2 as map_task_mode应用
    
    App1->>EC1: 1. 发送请求
    EC1->>EM1: 2. 创建请求事件
    EM1->>EB1: 3. 分发请求事件
    EB1-->>EB2: 4. 请求事件交换
    EB2->>EM2: 5. 接收请求事件
    EM2->>App2: 6. 处理请求
    App2->>EC2: 7. 创建响应
    EC2->>EM2: 8. 创建响应事件
    EM2->>EB2: 9. 分发响应事件
    EB2-->>EB1: 10. 响应事件交换
    EB1->>EM1: 11. 接收响应事件
    EM1->>EC1: 12. 处理响应事件
    EC1->>App1: 13. 返回结果
```

## 组件关系图

```mermaid
classDiagram
    class EventManager {
        +initialize()
        +publish()
        +getHistory()
        +dispose()
    }
    
    class EventBus {
        +subscribe()
        +unsubscribe()
        +publish()
        +dispose()
    }
    
    class EventDispatcher {
        +dispatch()
        +registerHandler()
        +unregisterHandler()
    }
    
    class EventCoordinator {
        +sendAndWait()
        +sendResponse()
        +cleanupEvents()
    }
    
    class EventHandlerBase {
        +handleEvent()
        +registerEventHandlers()
        +registerHandler()
        +unregisterHandler()
    }
    
    class EventListener {
        +listen()
        +listenToSource()
        +cancel()
        +dispose()
    }
    
    class BaseEvent {
        +eventId
        +eventType
        +timestamp
        +source
        +data
        +priority
    }
    
    EventManager --> EventBus : 使用
    EventManager --> EventDispatcher : 使用
    EventDispatcher --> EventHandlerBase : 调用
    EventCoordinator --> EventManager : 使用
    EventListener --> EventManager : 使用
    EventHandlerBase --> EventManager : 使用
    EventManager ..> BaseEvent : 处理