Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196581;
	b=QzRGTzQ9Oms2QA7SoasxGqYug1lsJGd8QrWBbVCZwM/Qam9L4DCkUqvuR5HV0m43lkjA
	 +vSJOs1JvSwSyAsbl2R00yXdTVOvYbpz3g36kUdI3yYGJKc8mq1Gll6FR2CJQkPggx5w7
	 U01VaMnUGmY0vgQi8Hj4sSWyKTJsxUvF1eW2ka1vOobvyoFs64m3Al+/I0VIvjUJml2Vd
	 hhfQJR6pxjpg+2dZ9ccZeXvD3MoW9eH7yO/KDEEob/frWhICvM8u+bLmSo8/n50jrG5bv
	 J6vtK5OaCd3umSesxKF4p/4PYg5IZClEJA6CtNf071+xxm9I5qH6TbXAjl5lBcy9L6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196581;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ypoLUISW4QdAxl2DzDbTfLWdGvJ3mEI5CU43oDdwhnw=;
	b=plBpCLp6dNSMMDy6fNAKfpgVVU/Z8eOEb/H++JfPw5rlxxSPoJVcBwGOODNq+bh+5lY5
	 tf1RDcB6UhQFOuNq6E5slHj0ALiUgi0UcW4WXAKyYFxHg/9jTcsbd6JyNsjWr9P+lsaZB
	 gSU4BSxEu4qfkh4we9c141+8nyWQL+lkTl8B8oGfNunD631OMtsHVxMwy0vrOf+Bp+AZv
	 4FY4v4OodoUvBD1163GuF+9dCsdBu5Pxb+SIjV1x8z6dQEKQxyhSBaPeVQDuYQIPA+i1E
	 8hXASaw3IxWKYafZCgr78LKiHMFM85y0DrI4VR77LmCr3EUjPZ1suQ1ETJO0MOTiUSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=L26e8kVn;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=V6TmjGis;
	arc=none smtp.remote-ip=104.30.16.84
Received: from bg-ie.cloudflare-smtp.net (bg-ie.cloudflare-smtp.net [104.30.16.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174B1606A31F
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 11:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=L26e8kVn;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=V6TmjGis
DKIM2-Signature: i=1; m=1; t=1798196580; d=exposition.systems; mf=PGIxYXVr
	bWU3YmRlc2NoNHIycHg2NmtmbWw1dGFjeGk0c3d2dXR4bGN4ejVmMmRiNjJjbmFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3Jn
	Pg==; s=cf-bounce:rsa-sha256:aj/5Frv3TqgWAAXXch+NvtEDjJNkvtHT9e8MkohYXQp9
	P8e7qT69fe8atCDhPYYkwgI1Si7JNLgLE95+zrCYBLyJ7C3CrcMTZ/elYf0SsTLpbW8zjh6n
	JI5FbZhawcdlETSP1FaTbnmR3HE8iVOzlY5oiEbqyaUChvNl0fI78g5ZzFeiWQOryqX6G8Hm
	MX9NzPjPuyGbHAKPGcU0GC9Yd8yPIB1nA2Wx+FbJ4RTH9TCPOpGuUcTolqD0+zPSGbjeJ25o
	ttYD464lvRP4LupBIaNi5M29Bgo/9hglcR6srkAAaTvotTAKMYfNrVlou0AmgZzjy+emq4Qo
	0RIRPwZIpA==;
Message-Instance: m=1; h=sha256:LD/wZHb5YJeElni+eEZfXAL86+3c+TXF+MEAmfeE
	cmo=:mKCoRuno7k1fVToGyRpMVUpOLnAqbXS8yJKQzxqErJs=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196580; x=1798801380; bh=
	ypoLUISW4QdAxl2DzDbTfLWdGvJ3mEI5CU43oDdwhnw=; b=L26e8kVn9CBV5R3K4yMi7sZf4Gn
	OPXSlTQWbcT2DqFSMp4lIRf5vUNT95NYrSifF32V2cT6YoWTwi9rxK+rqB7dEFfPJ5tT47aoDIg
	nRlWX58i1ctV7798bsQaUOeMKNVwQ8MmK5Lg+AWu9jPhG35iHiKdC0UR2HxEHHtLJmj3QgtYchA
	LP747Ed9F3pasPDj9Ku3TvN+wzg/1ICSoRVH7l+Z1ntIsTYQqgFjjKGU4IRq3Y2SvNOm0cJ7AoQ
	+nupNgZ95IOlF+w8EOAEMr5ocnHUAYT0Vm/wC4PSFxkFMJecNh2g6bgURB5FyxSVvHjtO+Gy4wK
	5tGyOZUM74xLGrA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196580; x=1798801380; bh=
	ypoLUISW4QdAxl2DzDbTfLWdGvJ3mEI5CU43oDdwhnw=; b=V6TmjGisQQZTGAPXTG3XBmVXv8T
	wew+NCIMCFOAOHFs5EOFaph7rDiiGC+winv2kv5L8nd1pvvuD8iEgOAIkuKsZ0UcNgpLfbV0Fp7
	pSwjFJ4m58bdb9GxogxXMuMhJF6Zm1QfLOz2ew/vZY99Ol3ZkyisX/xmx92RNiSkhl0hqeOYRoB
	oLUbYBc+uwNTGO+Kk8gxXgg/hrk3Tv6jVsGGOfe3c5USkaqmfZRPHawU6o06P2NQUJpUwDz+rog
	eTWoNiaW9YzfGITb4mgAhd0ovLCE0SMxAj1mqCpj6xkRqNa3Vsp036FwNC2TZCaCG88cs440z8T
	8M25djghMHDi1bQ==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <9OQo7Vr1knH1J7q3FjT5WnJ5MVtLBI25lz1x@exposition.systems>
Date: Fri, 25 Dec 2026 11:02:56 +0000
Subject: [PATCH v2 2/2] md/raid5-ppl: check entries_count when loading a PPL
 header
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <AjjwrVDW3Sfj49PDiv1mHsCSsYidu1rIwwJO@exposition.systems>
References: <AjjwrVDW3Sfj49PDiv1mHsCSsYidu1rIwwJO@exposition.systems>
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

entries_count is read from disk and used as a loop limit without a check.
A header with a valid checksum and a count above PPL_HDR_MAX_ENTRIES
makes ppl_load_distributed() read past the header page. KASAN reports
an invalid read, followed by an oops.

md never writes such a header, so this needs crafted metadata.

Treat it like a header with a bad checksum.

Fixes: 4536bf9ba2d0 ("raid5-ppl: load and recover the log")
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Changes since v1:
- Was patch 3/3.
- Check before the signature is used. With external metadata, v1 kept the
  signature of the rejected header and the array did not start (Sashiko).

Tested on md-7.5 in QEMU with a crafted header on the last disk, with 1.2
metadata and with an external metadata array set up through sysfs. Both
oops before and start after. With external metadata and the bad header on
the first disk, the array still does not start, because no signature is
set for that disk. From the code, a bad checksum there does the same.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 83ebabd88..c507759aa 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1109,6 +1109,15 @@ static int ppl_load_distributed(struct ppl_log *log)
 			break;
 		}
=20
+		if (le32_to_cpu(pplhdr->entries_count) > PPL_HDR_MAX_ENTRIES) {
+			pr_debug("%s: invalid ppl entries_count: %u (offset: %llu)\n",
+				 __func__, le32_to_cpu(pplhdr->entries_count),
+				 (unsigned long long)pplhdr_offset);
+			pplhdr =3D prev_pplhdr;
+			pplhdr_offset =3D prev_pplhdr_offset;
+			break;
+		}
+
 		signature =3D le32_to_cpu(pplhdr->signature);
=20
 		if (mddev->external) {

