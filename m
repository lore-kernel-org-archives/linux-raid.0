Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994502;
	b=MYpMaenEV9svhGesb6TlUJbSa2O0FnP2MAGrtrsBJndJa/RdlSEgBILhqAkxXcjepzrN
	 ssDk5W0cQTwrTaJlZdno4FdGHQhBdmEfNGWEq0wvQk09ml8XKeT5hq9jmxnfBvAay2Ks4
	 Wu4ppi6+2/KAoYT+R9/jroUQ8qUPFIp9Trvz5oNJAhyC22dJqh01r9Cz9R81ODJ8d712q
	 smVdqD7jvzEavjtvgS8+s+ibLbwxYdESWSQ4HnO9XaG6u86SNa2gdtHC6B8xxaYparxc9
	 BFZIyJWt/zTEuXNCCRPYovK0y/I9uQTEa7G2m2FrbEgY+Fz7rLFl7FPNvkEJ7Bgne1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nQSJBtgxcLpty0g4HqHFvG5zUJNsJwp3s3RJI/c/FUQ=;
	b=McWgvaGqiRi38aQyOo7U5Pvo5kOmVbrm/SAATzV29WTPwm5/1tVqM0zzJc7fGT8B1+L8
	 RyMBbU243JXRPKtVRW/+Moi9TgzQlPPCY/0R6RRb18ERLSA0mwo5H/LikZfj1BYSjMX00
	 qjqx/RiBXuHv8/67p9D6ompp9F5GpsGcrB6UuD/XVDsq5sNVSWZx+64C+34JEAoC1BZVq
	 qkU4Y5Oufa0Q2WeduORuNposUTgAMly0SyowGqHXHjJvmBXfJDpd+vyUABFlOR1FVRI/t
	 BhSRB5tv7GNXpazYMiMy4cRG3u9iiho5Jow5K1zHbcSLIv6XnHMD9qcyKi1dMDlsGog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=WZaZriBo;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C178E606A31C;
	Sun, 29 Nov 2026 23:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C178E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=WZaZriBo
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jd37n20BLzlfvqJ;
	Sun, 29 Nov 2026 23:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1795994499; x=1798586500; bh=nQSJBtgxcLpty0g4HqHFvG5z
	UJNsJwp3s3RJI/c/FUQ=; b=WZaZriBoW22FJoZY1JM0UaPzNQCLb9PpmE4k4ONU
	hPTFHOPGH9nw6jvro9b5mQk6cUbeMAF/TTPd2mdq4ja9v+hHvNjOprhUXwBX/b1O
	Kqkd7g4XD2gzAzi7nKm02tn4pjYBaTNA+M4M/mk31vCHcYaLjcueIlo7CUmos9El
	VVdQdMACRF0+seC7ZEuvB0bGgHaPSeJpDrwfHtUhaZJLobl/pt2YC3K9wvgi/4D1
	FQ8hgo68UnL+PKqdprTJnJAC5A6qtV+4/EwrYQaIgSS/3t+Lh67NsN4nz6Onp6VZ
	zm1CRZwXqtJDAkSAfQbDyAU9VdnFQ79/wPYewR/+XBZohw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id iC-Zk_iMSEb3; Sun, 29 Nov 2026 23:21:39 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jd37k6dxtzlfvpK;
	Sun, 29 Nov 2026 23:21:38 +0000 (UTC)
Message-ID: <727ea9f3-351b-4ef3-b368-437a2b999e97@acm.org>
Date: Sun, 29 Nov 2026 15:21:37 -0800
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
Subject: Re: [PATCH] md/raid5: Fix out-of-bounds access on non-contiguous NUMA
 nodes
To: yukuai@fygo.io, Song Liu <song@kernel.org>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 linux-raid@vger.kernel.org, stable@vger.kernel.org,
 Patrick Bernier <patbernier@google.com>
References: <c6d8950738e77f0b5a44c4e00aa7364395dccdff.1795458253.git.bvanassche@acm.org>
 <4232814c-d0ea-4532-92da-9c4402e3ce1a@fygo.io>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <4232814c-d0ea-4532-92da-9c4402e3ce1a@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 11/28/26 8:17 PM, yu kuai wrote:
> =E5=9C=A8 2026/11/24 2:24, Bart Van Assche =E5=86=99=E9=81=93:
>> Fixes: 851c30c9badf ("raid5: offload stripe handle to workqueue")
>> Cc: stable@vger.kernel.org
>> Reported-by: Patrick Bernier <patbernier@google.com>
>=20
> Since there is not report URL followed by Reported-by, this tag is remo=
ved.
Hi Kuai,

This issue was reported to me via private email. Hence no URL below=20
Reported-by. Do you agree that the reported deserves to be credited in
this case?

Thank you,

Bart.
