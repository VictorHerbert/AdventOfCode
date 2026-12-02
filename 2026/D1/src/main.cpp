#include <bits/stdc++.h>

using namespace std;

int main() {
    map<int, int> mFreq;
    vector<pair<int,int>> vFreq;
    int in;
    while(cin >> in)
        mFreq[in]++;

    cout << "mFreq\n";
    for(auto [k, v] : mFreq){
        cout << k << " " << v << endl;

        vFreq.push_back(make_pair(v, k));
    }

    sort(vFreq.begin(), vFreq.end());

    cout << "\nvFreq\n";
    for(auto [v, k] : vFreq){
        cout << v << " " << k << endl;
    }

    int prod = vFreq.begin()->second *
        (vFreq.begin()+1)->second *
        (vFreq.begin()+2)->second;

    cout << prod << endl;
        
    return 0;
}
