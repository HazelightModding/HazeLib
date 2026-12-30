/*
Useful extensions to the `FFileHelper` namespace.
*/

namespace FFileHelper
{
	void AppendStringToFile(FString String, FString FilePath) {
		FFileHelper::SaveStringToFile(String, FilePath, FFileHelper::EEncodingOptions::AutoDetect, uint32(EFileWrite::Append));
	}
}