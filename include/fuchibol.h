#ifndef FUCHIBOL_H
#define FUCHIBOL_H
#include <stdint.h>
typedef struct { float x,y,z; } FVec3;
typedef struct { float m[16]; } FMat4;
typedef struct { FVec3 position,target,up; float fov_deg,aspect,near_z,far_z; } FCamera;
typedef struct { FVec3 p; uint32_t color; } FVertex;
typedef struct { FVertex *v; uint32_t count,capacity; } FMesh;
typedef struct { int up,down,left,right,pass,shoot,sprint,pause; } FInput;
typedef struct { FVec3 pos,vel; float yaw,phase; int team,has_ball; } FPlayer;
typedef struct { FVec3 pos,vel; } FBall;
typedef struct { FPlayer players[22]; FBall ball; unsigned score_home,score_away; float clock; int paused; int pause_was_down; int possession; int last_kicker; } FMatch;
void fmat4_identity(FMat4*); void fmat4_mul(FMat4*,const FMat4*,const FMat4*); void fmat4_perspective(FMat4*,float,float,float,float); void fmat4_look_at(FMat4*,FVec3,FVec3,FVec3); FVec3 fvec3(float,float,float);
int scene_build_match_mesh(FMesh*,const FMatch*);
int mesh_init(FMesh*,uint32_t); void mesh_free(FMesh*); int scene_build_pitch(FMesh*); int scene_build_goal(FMesh*,FVec3,float); int scene_build_player(FMesh*,FVec3,float,uint32_t); int scene_build_ball(FMesh*,FVec3,float,uint32_t);
void match_init(FMatch*); void match_update(FMatch*,const FInput*,float); void camera_update(FCamera*,const FMatch*);
int ps3_input_init(void); void ps3_input_read(FInput*); void ps3_input_shutdown(void);
int renderer_sw_draw(uint32_t *color_buffer, float *depth_buffer, int width, int height, const FMesh *mesh, const FMat4 *vp);
int rsx_backend_init(void); void rsx_backend_begin_frame(void); void rsx_backend_draw_mesh(const FMesh*,const FMat4*); void rsx_backend_end_frame(void); void rsx_backend_shutdown(void);
#endif
