//
//  metal4c_cal.mm
//  Kicad
//
//  Created by Michael Larson on 5/23/26.
//

#include <wx/image.h>
#include <wx/log.h>
#include <wx/dcclient.h>

#if 1
#else
#include <gal/cairo/cairo_gal.h>
#include <gal/cairo/cairo_compositor.h>
#include <gal/definitions.h>
#endif

#include <geometry/shape_poly_set.h>
#include <math/vector2wx.h>
#include <math/util.h> // for KiROUND
#include <trigo.h>
#include <bitmap_base.h>

#include <algorithm>
#include <cmath>
#include <limits>

#include <pixman.h>


using namespace KIGFX;


METAL4C_GAL_BASE::METAL4C_GAL_BASE( GAL_DISPLAY_OPTIONS& aDisplayOptions ) : GAL( aDisplayOptions )
{
    // Initialise grouping
    m_isGrouping = false;
    m_isElementAdded = false;
    m_groupCounter = 0;
    m_currentGroup = nullptr;

    m_lineWidth = 1.0;
    m_lineWidthInPixels = 1.0;
    m_lineWidthIsOdd = true;

#if 0
    // Initialise Cairo state
    cairo_matrix_init_identity( &m_cairoWorldScreenMatrix );
    m_currentContext = nullptr;
    m_context = nullptr;
    m_surface = nullptr;
#endif
    
    // Grid color settings are different in Cairo and OpenGL
    SetGridColor( COLOR4D( 0.1, 0.1, 0.1, 0.8 ) );
    SetAxesColor( COLOR4D( BLUE ) );

#if 0
    // Avoid uninitialized variables:
    cairo_matrix_init_identity( &m_currentXform );
    cairo_matrix_init_identity( &m_currentWorld2Screen );
#endif
    
}


CAIRO_GAL_BASE::~CAIRO_GAL_BASE()
{
    ClearCache();

    if( m_surface )
        cairo_surface_destroy( m_surface );

    if( m_context )
        cairo_destroy( m_context );

    for( _cairo_surface* imageSurface : m_imageSurfaces )
        cairo_surface_destroy( imageSurface );
}


virtual ~GAL();
virtual bool IsInitialized() const { return true; }
virtual bool IsVisible() const { return true; }
virtual bool IsCairoEngine() { return false; }
virtual bool IsOpenGlEngine() { return false; }
virtual void DrawLine( const VECTOR2D& aStartPoint, const VECTOR2D& aEndPoint ) {};
virtual void DrawSegment( const VECTOR2D& aStartPoint, const VECTOR2D& aEndPoint,
virtual void DrawSegmentChain( const std::vector<VECTOR2D>& aPointList, double aWidth ){};
virtual void DrawSegmentChain( const SHAPE_LINE_CHAIN& aLineChain, double aWidth ){};
virtual void DrawPolyline( const std::deque<VECTOR2D>& aPointList ) {};
virtual void DrawPolyline( const std::vector<VECTOR2D>& aPointList ) {};
virtual void DrawPolyline( const VECTOR2D aPointList[], int aListSize ) {};
virtual void DrawPolyline( const SHAPE_LINE_CHAIN& aLineChain ) {};
virtual void DrawPolylines( const std::vector<std::vector<VECTOR2D>>& aPointLists ){};
virtual void DrawCircle( const VECTOR2D& aCenterPoint, double aRadius ) {};
virtual void DrawHoleWall( const VECTOR2D& aCenterPoint, double aHoleRadius,
virtual void DrawArc( const VECTOR2D& aCenterPoint, double aRadius,
virtual void DrawArcSegment( const VECTOR2D& aCenterPoint, double aRadius,
virtual void DrawEllipse( const VECTOR2D& aCenterPoint, double aMajorRadius, double aMinorRadius,
virtual void DrawEllipseArc( const VECTOR2D& aCenterPoint, double aMajorRadius, double aMinorRadius,
virtual void DrawRectangle( const VECTOR2D& aStartPoint, const VECTOR2D& aEndPoint ) {};
virtual void DrawGlyph( const KIFONT::GLYPH& aGlyph, int aNth = 0, int aTotal = 1 ) {};
virtual void DrawGlyphs( const std::vector<std::unique_ptr<KIFONT::GLYPH>>& aGlyphs )
virtual void DrawPolygon( const std::deque<VECTOR2D>& aPointList ) {};
virtual void DrawPolygon( const VECTOR2D aPointList[], int aListSize ) {};
virtual void DrawPolygon( const SHAPE_POLY_SET& aPolySet,
virtual void DrawPolygon( const SHAPE_LINE_CHAIN& aPolySet ) {};
virtual void DrawCurve( const VECTOR2D& startPoint,    const VECTOR2D& controlPointA,
virtual void DrawBitmap( const BITMAP_BASE& aBitmap, double alphaBlend = 1.0 ) {};
virtual void ResizeScreen( int aWidth, int aHeight ) {};
virtual bool Show( bool aShow ) { return true; };
virtual int GetSwapInterval() const { return 0; };
virtual void Flush() {};
virtual void ClearScreen() {};
virtual void SetIsFill( bool aIsFillEnabled )
virtual void SetIsStroke( bool aIsStrokeEnabled )
virtual void SetFillColor( const COLOR4D& aColor )
virtual void SetStrokeColor( const COLOR4D& aColor )
virtual void SetHoverColor( const COLOR4D& aColor )
virtual void SetLineWidth( float aLineWidth )
virtual void SetMinLineWidth( float aLineWidth )
virtual void SetLayerDepth( double aLayerDepth )
virtual void BitmapText( const wxString& aText, const VECTOR2I& aPosition,
virtual void Transform( const MATRIX3x3D& aTransformation ) {};
virtual void Rotate( double aAngle ) {};
virtual void Translate( const VECTOR2D& aTranslation ) {};
virtual void Scale( const VECTOR2D& aScale ) {};
virtual void Save() {};
virtual void Restore() {};
virtual int BeginGroup() { return 0; };
virtual void EndGroup() {};
virtual void DrawGroup( int aGroupNumber ) {};
virtual void ChangeGroupColor( int aGroupNumber, const COLOR4D& aNewColor ) {};
virtual void ChangeGroupDepth( int aGroupNumber, int aDepth ) {};
virtual void DeleteGroup( int aGroupNumber ) {};
virtual void ClearCache() {};
virtual void ComputeWorldScreenMatrix();
virtual void SetTarget( RENDER_TARGET aTarget ) {};
virtual RENDER_TARGET GetTarget() const { return TARGET_CACHED; };
virtual void ClearTarget( RENDER_TARGET aTarget ) {};
virtual bool HasTarget( RENDER_TARGET aTarget )
virtual void SetNegativeDrawMode( bool aSetting ) {};
virtual void StartDiffLayer() {};
virtual void EndDiffLayer() {};
virtual void StartNegativesLayer(){};
virtual void EndNegativesLayer(){};
virtual void DrawGrid() {};
virtual bool SetNativeCursorStyle( KICURSOR aCursor, bool aHiDPI );
virtual void DrawCursor( const VECTOR2D& aCursorPosition ) {};
virtual void EnableDepthTest( bool aEnabled = false ) {};
virtual bool IsContextLocked()
virtual void LockContext( int aClientCookie ) {}
virtual void UnlockContext( int aClientCookie ) {}
virtual void BeginDrawing() {};
virtual void EndDrawing() {};
virtual void beginUpdate() {}
virtual void endUpdate() {}
virtual bool updatedGalDisplayOptions( const GAL_DISPLAY_OPTIONS& aOptions );
