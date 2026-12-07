Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636162;
	b=nC8d1Fx+77RENdiwyQdfPFGJi42xbtoH/8SGRflx/hv7Otqn22yWNigxqW2r+OAMa/V0
	 OtbL/Y4tsuDfojZMboKtl5G4260xG3Uyfuywae7nYIACt1C9gaGa17W51YaYbNLmsCxwZ
	 TR7c1a+OekOyO/rHwH25dJxYdXdmy+T/q84Fa8YBXmgcyw73knj/4pf30Y6i/R3LfQ7bW
	 P97Bk24sRW/f6d6+99njANXBr9G+sjUkFlrQUNaS3yNrUtRUVflHGcUx5i/01iAmZG4/b
	 ZtLaf/qZU+J3Dyu2eaaoEg2VOVFPp7l1X2Q+ghGYUgizUd7L42MxuRx9Bsk8/r6AdTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=h3FGKxK7U4QNyl4mat17X1x34ayeLu0afCodzzuBBUA=;
	b=l2yhdwCzHFzPQHDDl7Sl9J90pCwqeTQTQFa1g4DQu9JgwR3lon/tKXWsDJXfJa/u1R0I
	 DzkCEA0eU82igfi5I0/pEQwwjL93uc+gFKyb7F8WOIBl+pYzMI7igwMDdorTD2/fwNH1a
	 3SM64uzxuVSeqHeyns1SP/UHbCouIYMRJry2RveYbBeyt/svuqrlrDAOFesyEU0ZV8AUy
	 d9QT+vf6Hgwqgx4J6vY/Rn4UIXO/u2LGzEO2qtr7HJeNEJ2sOKpfKbxkC2XbN4uFjGgTo
	 lcM47oInYxVWMBGgwIWRvKWaiUCdIe+ZexkUAkhcGGd30Pw1nkBd7vk2JaJT+zA+2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=SUMxcx8T;
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C50606A31D;
	Mon,  7 Dec 2026 09:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=SUMxcx8T
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jjcRF4VGZz6TlW;
	Mon,  7 Dec 2026 10:35:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796636153;
	bh=IOjovLgPJZ2LNgN/QSG6TnzansbpvspyPP5TZqiF1zs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=SUMxcx8TBg3kRHM/xJRI8Na1nH8rS0YD46Ls9/er7Y9ksG9hAjhnrnPKElOdSSUMo
	 tM6HKhUrVePwCL/cIakFpcf3n7jlHzv30wbP/KtrOYJ8WfcvZFTJxtuh75yhS/KTqn
	 7acRkpXgnmRxXtElECaP1wdMBt/uT0Qd30c5tN2fIoXOYsJ+J7Ac16h88kzIIAkX8l
	 JgBUli/QI618EZyuvYUXjqNuqBwx2dHs26OK1/lgfSogm1rXBz2Fgo43AEH9bpcFk1
	 1JHtcn+BLmstSlX5qBbL/THYZaPmc1kL3gTqP0NbDCXgRmMwCbfjIm8SJWBWHQrLJA
	 ucyjftIHgsxOw==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jjcRF3g0Wz4yVM;
	Mon,  7 Dec 2026 10:35:53 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jjcRD4Hx6z8svZ;
	Mon,  7 Dec 2026 10:35:52 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 8DB215F9ED;
	Mon,  7 Dec 2026 10:35:36 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <9831f184-7a57-4c99-8871-79f555389f24@leemhuis.info>
Date: Mon, 7 Dec 2026 10:35:34 +0100
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] md/raid10: far-layout member left with stale data
 after bitmap re-add (6.11+, 6.12.y, 6.18.y)
To: Eric Hagberg <ehagberg@janestreet.com>, linux-raid@vger.kernel.org,
 Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 stable@vger.kernel.org, regressions@lists.linux.dev
References: <20261130193139.1401044-1-ehagberg@janestreet.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261130193139.1401044-1-ehagberg@janestreet.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179663613713.1582021.8847888696680562239@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 8DB215F9ED
X-NC-CID: TGHoLj0LUZz9O1CwJx4ygHODVY2e8F+AduczRyNa0dlqqVIjk7c=

On 11/30/26 20:31, Eric Hagberg wrote:
>
> On 6.12.y and 6.18.y, re-adding a member to a RAID10 array with the far
> layout and an internal bitmap can complete "successfully" ([UU]) while
> the re-added member still holds stale data for regions written while it
> was absent. 6.1.y is not affected. This was seen on 2-disk
> far=2 arrays (NVMe, internal bitmap, 64 MiB bitmap chunk) after a member
> dropped out and came back; filesystems on the arrays were corrupted and
> "check" reported non-zero mismatch_cnt.

Thx for the report.

> [...]
> Questions:
> 
> 1. Does this analysis look right to you?
> 2. What is the preferred fix for 6.12.y and 6.18.y: backporting
>    7435b73f05fb together with the patches it depends on, or a smaller
>    targeted fix?
This is not my area or expertise, but as nobody afaics replied so far
let me give it a shot FWIW:

Usually the stable team prefers to stay close to mainline, so they
likely prefer "backporting 7435b73f05fb together with the patches it
depends on". But note the "usually" and "likely": if that would mean
huge changes then the other option will likely be preferred.

Ciao, Thorsten
