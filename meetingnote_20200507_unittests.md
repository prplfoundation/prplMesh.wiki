
# Refactorings to aid unit testing


* dependency should be injected?
* avoid calls to "new"
* template vs virtual functions: both work?
    * Let's go with virtual functions for now, is probably simpler in more involved cases
    * But using virtual interfaces incurs a preformance penalty
    * And only use interfaces when there is more than one implementation option
* Only use mocking for objects that use resources on the system, not for anything that's self-contained
* Avoid global variables because it fixes dependencies
* Path names should never be hardcoded
* Avoid calls to sleep(), time(), clock(), gettimeofday(), rand(), ...
    Basically, anything that is indeterminate or system dependent by nature
    If we REALLY need it, we should mock it
* Avoid having functions like "buildAndSend"
    Single responsibility principle
* Avoid inheriting classes that do something, try only inheriting from interfaces
    Try switching to composition whenever possibly


The example we were working with (needs a bit of a refactor, but the principles should be clear):
```cpp
class SocketInterface {
    public:
        int send(const char *buffer, size_t len) = 0;
};

class TcpSocket : public SocketInterface {
public:
    int send(const char *buffer, size_t len)
    {
        // real implementation
    }
};

class SocketMock : public SocketInterface {
    int send(const char *buffer, size_t len)
    {
        // mock
    }
};

class AgentManagerInterface {
    bool send_ack_to_agent(void)= 0;
};

//using templates ...
template<class Socket>
class AgentManager : public AgentManagerInterface {

    Socket m_socket;
public:
    AgentManager(Socket s)
    {
        m_socket = socket;
    }
    bool send_ack_to_agent(void)
    {
        int rv = m_socket->send("ACK", 3);
        return rv == 3;
    }
};
// ... or using interfaces
class AgentManager : public AgentManagerInterface {

    SocketInterface *m_socket;
public:
    AgentManager(SocketInterface *socket)
    {
        m_socket = socket;
    }
    bool send_ack_to_agent(void)
    {
        int rv = m_socket->send("ACK", 3);
        return rv == 3;
    }
};

//main.cpp
int main(void)
{
    std::string configPathName = PATH_NAME;
    ConfigurationManager config(configPathName);
    TcpSocket *sock = new TcpSocket(config->addr(), config->port());
    AgentManager<TcpSocket> am(config, sock);
    am->send_ack_to_agent();
}

//unittest.cpp
int test_send_ack_to_agent(void)
{
    SocketMock socket;
    ConfigurationManagerMock config;
    config->set_addr("127.0.0.1");
    AgentManager<SocketMock> am(&socket);
    EXPECT_CALL(socket, send(_, 3)).times(1) ;
    EXPECT_CALL(config, get_integer("port")).returns(1234);
    ASSERT_TRUE(am->send_ack_to_agent());
    EXPECT_CALL(config, get_address()).returns("127.0.0.1");
    ASSERT_FALSE(am->send_ack_to_agent());
}
```