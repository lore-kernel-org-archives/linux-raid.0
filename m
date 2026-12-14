Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278968;
	b=LTrbY0053Exuk13idRZCRfAryBoWGpVdBmLVfyOFLqxtYRgt5lJttOAmmgZBUC5Li2C0
	 4bIv1H3sjDZmNdefe5p80R9OaApGnn2Brqw10OsNFjLo8kNDlPEggEtE7CgEdJ1gt8wEw
	 SiSgFrmHR58r6iDyLzk4/LI1goiXG2XpibkQVsOTDKB5SYUEoDrUPFnW9KDakJjhao3fI
	 mmc+EW+7pjbyoJ/fLyEoJzON2Ml2aX2AcisXWA8RKiOBYO+CTjBAXFMjkzRRRUmTV60dK
	 34eVsvf1g02a3vZtwQtn1ZR3YOCBoLtVaBbnkc9JIVJLqmUGxfRcYYgrFf9g0uIxivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zIvl1QShRRevUiiKzlE1oZ/lzKgBviaAfYwHV9ehf8o=;
	b=xL1goV3uyvzgyakrVEIzGzxCpuKvHGg6Tqsy39YLfCj+qlDouKNUAKoBYUCAnkhTqqLz
	 gS2mo9HwrB3bUrbxYe6nSnp/1ZdyTf16H48WcxSNmYVGofCS46mkoPbyZFYrvvsSGUuon
	 HwAlWNdLG+BxoAdo/YVwvRcimPqLrKUBgGce8xv91ReKCqpYVo080s3yYgXjDKZE5VkCL
	 G8ThbDI8ZccBexOygMClocg+cq32rhshy3BRoRQ1YJEtz/EMJGaA2xiuEmBIqfys/U3M+
	 +FWjvQMPfTkDyeKW+6LfaiFW1ON16FDkVeIYnoFeuLQbbIki2ZjF8FDArx4LGHCFfqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyY1SRv7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA07B606A32F;
	Mon, 14 Dec 2026 20:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyY1SRv7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F14DA1F01564;
	Mon, 14 Dec 2026 20:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278968;
	bh=zIvl1QShRRevUiiKzlE1oZ/lzKgBviaAfYwHV9ehf8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PyY1SRv7zE9vx9tqmuyaM+h14K+VGRhqnyYh7QQ64mbS/Xm/m8SLeOHCT0V3fqNy+
	 B9y8pTJmg68iFQVVdUaVETWkcxSFWYSudF3Mq4xhzv/P2nvO/rzai0xAYN3K+CD5Dg
	 cHL9OkW8yUpsPNGbnPJhPOngobbrH2EhwQJrD/Wkv4QjY1jhJHjA9URQ4aci3vMtAK
	 Rgi5DHS4m4AplgcrdHUB7U8HSCMdj5rbceggychk86l3wmAKlDUakm8loAoOEITmXE
	 z0ALD28o6UeayVKllAEpH3HTaUBJxuxvtUG70C6QG0E5FIgaWbzvDoBCd1UBhGRU2j
	 1DnBOV33daC8Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-raid@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Yang Luohan <ylh440104@gmail.com>
Subject: Re: [PATCH 0/4] md/raid0: backport device count and allocation fixes to 6.18.y and 6.12.y
Date: Mon, 14 Dec 2026 15:09:10 -0500
Message-ID: <2026-12-14-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213-raid0-cover-0@ylh440104.gmail.com>
References: <20261213-raid0-cover-0@ylh440104.gmail.com>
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

> This series backports both, first to 6.18.y and then to 6.12.y.  The
> 6.18.y patches apply on v6.18.1, the 6.12.y patches on v6.12.118.

Thanks for the resend, this covers what I asked for except one thing:
1/4 and 3/4 shorten the upstream commit message of
078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlist allocations")
and drop its Link: trailer:

  Link: https://lore.kernel.org/linux-raid/20260308234202.3118119-1-gourry@gourry.net/

Could you resend with upstream's full commit message, Link: included, on
those two patches?

-- 
Thanks,
Sasha
