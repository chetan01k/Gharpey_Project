@echo off
echo ========================================
echo GharPey Communication Hub - Backend
echo ========================================
echo.
echo Installing/Updating dependencies...
cd backend
python -m pip install -r requirements-core.txt --quiet
echo.
echo Starting server...
echo Backend will be available at: http://localhost:8000
echo API Documentation: http://localhost:8000/docs
echo.
python main.py
pause

