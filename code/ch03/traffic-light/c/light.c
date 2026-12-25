// ANCHOR: light
enum light { RED, RED_YELLOW, GREEN, YELLOW };

int seconds(enum light l)
{
    switch (l) {
    case RED: return 30;
    case RED_YELLOW: return 2;
    case GREEN: return 25;
    case YELLOW: return 3;
    }
    return 0;
}
// ANCHOR_END: light

// ANCHOR: act
void stop(void);
void get_ready(void);
void drive(void);
void brake(void);
void call_service(void);

void act(int light)
{
    switch (light) {
    case 0: stop(); break;
    case 1: get_ready(); break;
    case 2: drive(); break;
    case 3: brake(); break;
    case 4: call_service(); break;
    }
}
// ANCHOR_END: act
