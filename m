Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105859;
	b=3qnJucRhsFdU4tpWy3Fdrvow3E7Ie5w6rLl6+5Y/ARTfQTZSku5HaEqSnEOhKrREfV20
	 2Y9LJCZ7xIsN662ug9TwbXCWePj7WoY+9wsgLi8+FiHsmbbkmqVVuCoRTSsVO06ls1OmQ
	 ohD7A1ZORvLwDVZaNOtL30RaX9rM2YN6WRmqWz+zlanElLEv//0TGgsx5Hhh2cNt02NoZ
	 TG8rwPwWK/oPr5N5GgGAhL3eqFeQQSVhvjTolSoo7fyoVH8PjB77m1MWLfPgT/uqUGRsn
	 75dGR4X9sxVlqA8xk3SUAtmPhGT55hvojDK76BjHFFW2ZesWuoB7ySIFpi8AiKCPH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105859;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8B0cmy3pnscissXBOrTLEToJY6bxoQyJDfgZnAnIvBA=;
	b=dMGSjg0YDZK2Ta+afcOSkIXx3sP+8KIzese2bJ3PkEgGZv+kJ3lDop5tlbAq5OainhNr
	 usAYuxruMVbxl4n5fferGxP/MT+Ecw/kRn15VttTq3VR7IrQF/8XRKhIfsPiWk2m/hcAI
	 WQNONmkjvRlM4yr5wviOJXhz/GJdSWVFc5cF6BImCH1rErMgmw5a0CqQC3bAgFN5WbpQf
	 8ePorh+QQJqNYk7TsLwpSGN1x11ThA494Nm5UYkIxjPTREy4igIbDWvWEnhEJ8s1WlZsL
	 HDyf55lxRa9FuErfy07DV7PRwSkVpCT+IRN3LEadFetRW7dAfHGm64zgwT+oTBNmcxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=JVXzXCKe;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KMlRPx6k;
	arc=none smtp.remote-ip=104.30.16.91
Received: from bg-jb.cloudflare-smtp.net (bg-jb.cloudflare-smtp.net [104.30.16.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF35606A69B
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 09:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF35606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=JVXzXCKe;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KMlRPx6k
DKIM2-Signature: i=1; m=1; t=1798105858; d=exposition.systems; mf=PGIxYXVr
	bHp3NWE2M2g3bmZpa2FleHFvbmt6Y21nZGVtbTVqcTZqa2prNXpwYXJsenNwNXFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3Jn
	Pg==; s=cf-bounce:rsa-sha256:bHb0aIvCvTIK6SZv8lc0ScPzF5yYySBIsBxv2uQOOfc3
	YC1tAHjK0Qq6JzHoywO3kZVnlUENKhkGFwcpBW4XGrS8lxmnGpyzWo/6TuvOAYzvKOyzvewZ
	oNNDysWtBlVBblpORNFjCLp8NgqEsia8CxHPd76AJ90fYvm4fZyLfpirMsx5EwPRsrrt9dAV
	hIE+MSRDFMiLUttLz5N7fR2ZoYVxDIDEzxEUh3vNzxsS+SgEeyhFpERz6j/OwMtohZflmVAO
	wBbgIB+NrmHuORxQAw9Vo66ydnale+CMSlZobsPrOHfW0xrjK9NEtFiqdmb8kcnQ56KDNVjQ
	ycM+Yst6wA==;
Message-Instance: m=1; h=sha256:ItR+MM0iep5gMghnE1O8eSM462HJU8S+cn9Q7/tn
	RIc=:eMI6+Aq8zL9lfP0K3fJybQPmp0j6RgvX0h/3jXGo36g=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105858; x=1798710658; bh=
	8B0cmy3pnscissXBOrTLEToJY6bxoQyJDfgZnAnIvBA=; b=JVXzXCKeCPdZhFDHkE3k37JSlMg
	TiDVweJOCExvB7pUe7xkuik5wVriRVCil5oGmgN6saR2IbedoSXNIIF2GIlWudH0mIGqWlghToJ
	URvp9JQOTr7Enwtmu4qP4YxtSh2kkEUZ5Agtafvf9CqFgpm/mrep4AD/sbIJWWlF4z/c2yjnSD2
	uyfBYK6ZHDQgyZtuVPlmm9H38Go/Uqljx61ErABIgx/zhpgtBdlAoDVaOQWBxoT3KJ4V8gE/CML
	rgZwU6sY+FdxKiUg878EfwKtN02knSQgMTCr35ZSei/6wgEj7HGM1jIf/M5igioMqJgVtinOcWP
	GjqX2V0lFm/cjRw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105858; x=1798710658; bh=
	8B0cmy3pnscissXBOrTLEToJY6bxoQyJDfgZnAnIvBA=; b=KMlRPx6kPuyXALAZeoDw/le+jhx
	524TMDPqZZtuDEHI+sld2rsqWbjkPAGkl6XUVU9L4VtCJ0BDcK9ZjgtQTllpaPugolm1cXP/Ozq
	yHFFaWmvdbRnaUO9MDyW50u1a4xiRDSOYyPihFHgBgG0f/Qf0JFE115ojxa8Mxy0S2UnG33QhIV
	JP9wdmztIpzIl4GFP7p3Ln544qW8yCwAoXdpFAsxnOittBgqIxRf6u8AU8jqrYdGPb83NTdLqkq
	Fl5t5SY4remMW2io9eqq4ODJETCyJ+mqJ4mVR3XjpVTR0hHgaF6j6iyQY7NCehNpdOa6paNRmWU
	wtz7A9uoemU3gKA==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <zSxzljnPcVdnzkWJ7ZAitNKafG8h0vTa0Cro@exposition.systems>
Date: Thu, 24 Dec 2026 09:50:49 +0000
Subject: [PATCH 2/3] md/raid5-ppl: don't start the array if the old PPLs
 can't be cleared
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

ppl_write_empty_header() zeroes the log so that old PPLs can't be
mistaken for new ones, but it ignores errors from
blkdev_issue_zeroout().

Generation numbers restart with the array. If old headers are left behind
the first one, the next recovery can take an old PPL for the newest and
apply its partial parity to a stripe that has been written since. The
parity is then wrong, the array is marked clean, and a disk failure loses
an acknowledged write.

Handle the error like a failed write of the empty header.

Fixes: 675dc2ccc27c ("raid5-ppl: Recovery support for multiple partial pari=
ty logs")
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Reproduced on md-7.5 in QEMU with injected errors: dm-flakey fails writes
to the log, except its first 4K, while a dirty array is started. After
one more write and a reset, recovery used an old PPL, a check found a
parity mismatch, and the write was lost once a data disk was failed. With
this patch the array does not start while the errors last. Once they are
gone, it starts and resyncs.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index c9bd1e1c9..9dc3e5ee8 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1040,8 +1040,12 @@ static int ppl_write_empty_header(struct ppl_log *lo=
g)
=20
 	pplhdr =3D page_address(page);
 	/* zero out PPL space to avoid collision with old PPLs */
-	blkdev_issue_zeroout(rdev->bdev, rdev->ppl.sector,
-			    log->rdev->ppl.size, GFP_NOIO, 0);
+	ret =3D blkdev_issue_zeroout(rdev->bdev, rdev->ppl.sector,
+				   log->rdev->ppl.size, GFP_NOIO, 0);
+	if (ret) {
+		md_error(rdev->mddev, rdev);
+		goto out;
+	}
 	memset(pplhdr->reserved, 0xff, PPL_HDR_RESERVED);
 	pplhdr->signature =3D cpu_to_le32(log->ppl_conf->signature);
 	pplhdr->checksum =3D cpu_to_le32(~crc32c(~0, pplhdr, PAGE_SIZE));
@@ -1053,6 +1057,7 @@ static int ppl_write_empty_header(struct ppl_log *log)
 		ret =3D -EIO;
 	}
=20
+out:
 	__free_page(page);
 	return ret;
 }

