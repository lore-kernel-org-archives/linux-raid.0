Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305676;
	b=2A1MxsH1A+SCZjMWer3/yRqTANShAkfWpC5y6G6awQpgYMQRlkGEdQ6qthoFPWI9Mrwh
	 D8PWPImc4YFe2RJiTp113cwg17r8NT+LN2QTsGyaclTuLYsZuRiJs0iPMtcY0Kr1ETGVE
	 5aZ1Jbo5WCDlBpl2TeczYC3D/g0tjhaCaEEEU+TmXzifPfvCsND1/P7YK1oOvvmZ9N5Qs
	 NTPbPViBi2HqRbLqTNjeTHWbpu+MPRIhD++BrGebJyo0ISEXyS8Mp0qNamaBg/ckY5UQH
	 XoZlIIiNRLNzkcUarxC/xTSAmSzhq0XN75QhMlcj7uflaRvjK/Qm8dJ73KW3PSt/pkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QxAMHXsF9lcxAOrkMipfju5m8aYW4P0GqACLzB3Y5xI=;
	b=kS2G2Iu8FdPAV7cJK3N8F6JEjc3fGaajtNJMjgF8Mjf6ksXQJAyPelU6qU5cRExGfuRu
	 1o/VuZpDQL8Fxb3ZLR7PWK84iDNe+Jedo0VIglEhv0AxX5MhaHRiP7xQLqL1GvxtdqrlI
	 kNRbR1kmAVfg7R1HWLdePGh8Eofv+UXEQ0JmWWjGO9/i3nQ9ABR4XrDpswK65HdyDl2Rf
	 iOjN54gFtR986+Zf3i7bG2tG3i7/bX+6TlTutrP8j97XCUUQmhI5014s9vwD6TAhX4K82
	 Mx4D1l+6PyDqF/QkqPi5MMLZWbxrvhVOg3KWtN2+oSpnVIpnfoZ1YLAmR1liymrUk2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcgy2ch5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC3E606A322;
	Thu,  3 Dec 2026 13:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcgy2ch5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07CBF1F00893;
	Thu,  3 Dec 2026 13:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305676;
	bh=QxAMHXsF9lcxAOrkMipfju5m8aYW4P0GqACLzB3Y5xI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fcgy2ch5KtCqu5yCiUpEltEJrhooiWZ/K0wUbL8F6eCbAR7AaQxI9yjVMeauEqXEW
	 gpm7/nbN6LUeh/5jXFk2rRH1okhx2tUjOi03bVwPiNpGIeQgFqEm0V2nPpHKLk5huv
	 gZsM/wIOMsnaTe9OdteB1Z3/nqVeOtBfLBXhrDXBW2tlKKaMULrKs1vMC+r55FQg0P
	 paL4pSRHwmbZyUohCcvl5hn0VCVVQVazLCtmvwcbS3eZ245KQXZa2f0N3AmzVW0JIM
	 jSM3Pv+Js7A43T4LcdGN7W1uKLkOWWMp+jcQLQtT4B6JC+FHHVpF9fHpMiijDtsyNF
	 zVHoGFoD+Z9Mw==
From: Sasha Levin <sashal@kernel.org>
To: Wang Yugui <wangyugui@e16-tech.com>,
	linux-raid@vger.kernel.org,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	Song Liu <song@kernel.org>,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	dannyshih@synology.com
Cc: Sasha Levin <sashal@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>
Subject: Re: panic for md ddf (14disks/raid6) on kernel 6.6.161 but not on kernel 6.12.115
Date: Thu,  3 Dec 2026 08:47:30 -0500
Message-ID: <2026-12-03-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <8a328f18-1735-4114-924a-73ccda4d1aa0@linux.dev>
References: <8a328f18-1735-4114-924a-73ccda4d1aa0@linux.dev>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Mainline (and 6.12.y) does not panic because active_io is initialized
> when the mddev is allocated:
>     mddev_init()
>       percpu_ref_init(&mddev->active_io, ...)

Queued the mainline commit that does that, "md: initialize 'active_io'
while allocating mddev", for 6.6, thanks.

-- 
Thanks,
Sasha
