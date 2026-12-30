Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663523;
	b=uVY9/2ma6rDiTYi4EcyWJyyDt/+ro7kBSDkAkkrFn1e3v0dCULIipDGG2ie9mJzrJj9t
	 ZYvHY5JRWEZdGUP7lFly/bpz0f5g5sBAoXKHDGGpT5b6/VsDb83qEb6Ndzh82KNzBaUgQ
	 xVZDwCOMTH+qhB+Ka378pbmoWuENzjBrDxNh5vVMQM2Y5qohWSiSuile3B+gEq4l2FHF9
	 owXDIG1b0pJJck1f36qexKuItwnYxG0UfLJjtzSVsS4A/kgS0pkGTnxGJeNud7vqfNmuy
	 AeoYgmyWKc9STA5camAUbSEG6NTBAJK9Fk+Qi6B2XnA/tt/+Wxt9zByZ5WYv+2Hz3Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N6wZPIegGgb72eASmrVe2l4w9ljR2DBTQuYRghYrM5E=;
	b=zR+uRuRPPkLkNo2O3HYr8l9wQ5Go61w5mfOFHll33UwPEcyBL/LrLAswJ2z4LCYP1ZqQ
	 uPPwdkDqIOWYR5B2lHJVOTFmc0S6ZgQ4iREGmblhD5tRKUR5dCh4vizzvTWrQpv0MJ4Hm
	 13IawX/EAvl8pWYh85nAVNY/k6V62b+BJs+GoV3qQ2cVBZ1OUaQuNxjmyv9ZD9b6HCw8Q
	 hXB6JfihAHLv8kI5pQ0ZZ+JH030pGSiwc5a3uNfrRywZ6FFPj+A6zNEmmX7SuGmWdTutt
	 xwPUy8rpnaG3jZqiG4dzcRkOo90Y/SB1geLxG1IQgXrEug/tWCBOq8cPox31LABumeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdXozOV8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6787606A68B;
	Wed, 30 Dec 2026 20:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdXozOV8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 874181F000DD;
	Wed, 30 Dec 2026 20:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663523;
	bh=N6wZPIegGgb72eASmrVe2l4w9ljR2DBTQuYRghYrM5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WdXozOV8NkX2POwevPcyZigFX6tEnwWwrWlekxf0RZ8yVURkn9WrnAST011zxt/6E
	 No5plYCIsIeyWKQ1eq9NdaGoY2AGz9c2628VZ20js28Qt7ZKX3jLFTbhXsNo30Y1lS
	 fIwlHy1cWBKy5Pmw3nzMQo8ZIXXPQmMDvAqTbhPMwxc39UEPSircQXga1w1ih8KRE8
	 /xmL7zt2XawCUHRfiyqLgGGjQPkBzP/VeaOPAQ5fLro+xhHjw1ZYbjKnudAHyUgYui
	 g1kXMOYbbCiJ8G7+djT9IgMFM26K4bXFOougOFcABFANiEnc3/VF/Jojuv+UzVXlCC
	 aS/TtwNLvI7fg==
From: Sasha Levin <sashal@kernel.org>
To: Showta Ishizaki <zakinko@snowrabbit.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Zhou Minqiang <zhouminqiang2@huawei.com>,
	Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>,
	linux-raid@vger.kernel.org
Subject: Re: [PATCH 6.18.y 6.12.y 6.6.y 6.1.y] md/raid10: fix stale bi_offset in sync_request_write()
Date: Wed, 30 Dec 2026 15:44:50 -0500
Message-ID: <2026-12-30-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229-raid10-stable-1@snowrabbit.org>
References: <20261229-raid10-stable-1@snowrabbit.org>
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

On Tue, Dec 29, 2026 at 08:44:33PM +0900, Showta Ishizaki wrote:
> [ Upstream commit 45c21dacd2992c46797d2af5a8244f3d5692e778 ]

Queued for 6.18, 6.12, 6.6 and 6.1, and the mainline commit for 7.4 and 7.3,
thanks.

-- 
Thanks,
Sasha
