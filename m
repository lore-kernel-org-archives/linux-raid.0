Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196583;
	b=06LRInIni3ugsOPn8g/MzWAE96INACt8aVt/zGN41c1Vb9a36pfUu+uEBd8ChOy/3gy1
	 V2PzBuIOlHgVXi12WKIz2uSE11Pvqn4zmXWEwuKmRcuataMH0aW7ryiUbMSkFwpBjX3oR
	 aCtZU44w7XsxInGFts/sk9UiOkSbJcfpZLbvCBbHWb6lAGBn+E8moyHKdXxJh3Znn/Ny4
	 Y1m50o+ae2SYc9mwvD/KdrXUPd5w9ZqqYj6XEnE8DWwqWMMQlufIlKIobmo/J5theO9B4
	 TfXEbCChtJTYetX/g2OFW5Iw5Two3/t1FEdLerXC5VMu5KwFXiJ1eG+L88WKKLTDoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196583;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bTsPvJ7Bt1yp6bAEeO570tGEgCh+uuIGmuMoT/2UNik=;
	b=FYGGDhjnOaeuDJ+/9G97iXM24v0kv7npZqSXC0LkvOYbJv262diAanQ6y3pW88cCq9Ci
	 7xl56/khjRsN+DwsKNy8Z12WvPhXI03wN1FKVvCK7QJeYPRd1Kx6Co9DzWzTuly0U3E0g
	 aseW21KeDQ5ZecQy3Vt1yo5Tpe2upF9FlGPPEbgcsJmBdujSrz26tCAZCDRD5HOM3+Wxc
	 lWBCoNal4hrlqdq0ckV1/kABxkNNk5trpZCrnX2FbOISTJLp/KwRid+kq5tmdDS5c0JNq
	 3FzfePn1LGkt/V0lP4aO66TtpZD19HezuyebcB/q0mtMLokoGZ5qwjJSaVqe0IwV41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=YozcLENe;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Y14B0g8Q;
	arc=none smtp.remote-ip=104.30.16.91
Received: from bg-jb.cloudflare-smtp.net (bg-jb.cloudflare-smtp.net [104.30.16.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6CF606A33B
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 11:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6CF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=YozcLENe;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Y14B0g8Q
DKIM2-Signature: i=1; m=1; t=1798196582; d=exposition.systems; mf=PGIxYXVr
	bXM1ZWh3NTVwdG00aHFqdDM0Nmt6N3pxanZhcmF3cGQ0ZDR5dmR1NTRwMnQ1ZHFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3Jn
	Pg==; s=cf-bounce:rsa-sha256:WFtmduHeK56y0L02GapLjCA2XZfC3D2DvjPPkzgnjd6l
	DrhoWVIZHsevhg1fzoWmNgNS/NPJHggdJsQmffrHcOWJ5x+cYr9jINJX2tX7jXmLVjx6t33h
	KzynWusG/BXIDNQEsGcb6Uc2HMWChoD6hDM6KLlVy6ygMBUOQg81uD+HP6Cf22r/cR1I18LV
	1Zpi76qJTzZ9R+CgJ2tGfjPaRw+oK7qjdOvtyr4TrJgAvc0WCgB0sSI8WCp92hnoof/Xtc8H
	pFyY+fBEwNE6gag70dd5I2qp1x+1/GZbRXax3VRdwdtCz+A5/D9hS/vlVpORlpXHhZVv/LBr
	INJx7BOnsg==;
Message-Instance: m=1; h=sha256:lb29guK58xKxmChVos+u45UpPIOfDq75FG1H3OTO
	6IM=:AoAyLf19bEshKAsSizj6l13xeAB58vBgTaWwgMlxtQs=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196582; x=1798801382; bh=
	bTsPvJ7Bt1yp6bAEeO570tGEgCh+uuIGmuMoT/2UNik=; b=YozcLENeSBt64FOSLYITfsbgrzb
	Jgc4o0HW+vUfgeTyCAc1PsuKwM8rZ1L/iOI0iTdu3FuyfxuJpl/2K/B0gyI3hrK7iiMHBfS8tPq
	PSdFn6PXZaE1wqezFIDaJpWqu1l4elWAoQBbTEsESAM3o+/f4h9in9pQScctQMpRNLOXgCag5g8
	UKcs2aYtpbj+ctIH3kh9IEJEw4AEMgFkXh/HF8b/P+Vvgh5p5r30VDdoKxkqaEoiG3CHCd1peHv
	SGUdUXdbI/CLjPOazYbHRdxNU4vMNQ1hdN0rIY87FD82+xCYNSFXQtX0B157jxKpgY2+3yuTiCi
	T7Ful5dyJ30Wngg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196582; x=1798801382; bh=
	bTsPvJ7Bt1yp6bAEeO570tGEgCh+uuIGmuMoT/2UNik=; b=Y14B0g8QYs7Rw0jlhP2e4UR8CTN
	NhmsEG144GT2krm/+B6CUbdovcuX+4ev96MbKfvrg8SzzQmMg0Q3p532jql6VLH2HDNRzOZm+u9
	ymM3ES0pDnFXwxx+JghAPhy4BJNUF9FXuGQVDqRSqgkhP2YwRfsQ97vAQkYvtxRtErMrlsG2qxX
	xYRb9QcflVx6UpBdk/xQOJeCknNu/qlP0k+VXzlT+wv7+349a2IA7Ol9zTBdygVP6YtZ2/CWDRP
	yIRWC2t0gIE5VeMXYfSSK3d3A2PfdLU5fR+3slYKaK3omJvHZekblGw13csU5q9Y02NG583gLj5
	F/8QXOlopJafcRQ==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <rs66bZZiSnI8eDphDKIYiPFFG1SRNmDaKx7F@exposition.systems>
Date: Fri, 25 Dec 2026 11:02:53 +0000
Subject: [PATCH v2 1/2] md/raid5-ppl: fix recovery when the newest PPL is at
 the end of the log
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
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

ppl_load_distributed() gets the end of the log wrong in two ways.

If the newest PPL is the last one that fits, the loop ends through its
while condition and pplhdr_offset already points past that PPL.
ppl_recover() then reads the partial parity from the wrong place, the
checksum does not match and the entry is skipped. If a data disk is also
missing, its data is then reconstructed from stale parity, and reads
return wrong data for blocks that were not being written at the time of
the crash.

The loop also never reads a header in the last 4 KiB of the log. The PPL
of a full stripe write has no partial parity, so it fits there. It is
missed and the PPL before it is taken as the newest. If that is also a
full stripe PPL, the array is marked clean although the parity of the
newest stripe is stale. If not, its partial parity is read from the wrong
place, which normally ends in a resync. Fixing only the offset would lose
that resync, so both need to be fixed together.

Restore the offset after the loop and check the last header as well.

Fixes: 675dc2ccc27c ("raid5-ppl: Recovery support for multiple partial pari=
ty logs")
Cc: stable@vger.kernel.org
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Changes since v1:
- Also check the last header in the log. With v1, a full stripe PPL there
  was missed and the older PPL before it was replayed (Sashiko).

Tested on md-7.5 in QEMU with a 3-disk array and the default 1 MiB PPL,
filled up to its end. The last parity write is dropped with dm-flakey
before a reset.
- Newest PPL has partial parity, array started without one data disk: a
  block on the missing disk reads back wrong before, correct after.
- Last two PPLs are full stripe ones: no resync and mismatch_cnt 8
  before, recovered after.
- Only the last PPL is a full stripe one: resync before, no resync and
  mismatch_cnt 8 with v1, recovered with v2.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 2e459d4c6..83ebabd88 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1082,7 +1082,7 @@ static int ppl_load_distributed(struct ppl_log *log)
 	}
=20
 	/* searching ppl area for latest ppl */
-	while (pplhdr_offset < rdev->ppl.size - (PPL_HEADER_SIZE >> 9)) {
+	while (pplhdr_offset <=3D rdev->ppl.size - (PPL_HEADER_SIZE >> 9)) {
 		if (!sync_page_io(rdev,
 				  rdev->ppl.sector - rdev->data_offset +
 				  pplhdr_offset, PAGE_SIZE, page, REQ_OP_READ,
@@ -1146,6 +1146,9 @@ static int ppl_load_distributed(struct ppl_log *log)
 		pplhdr_offset +=3D PPL_HEADER_SIZE >> 9;
 	}
=20
+	if (pplhdr && pplhdr =3D=3D prev_pplhdr)
+		pplhdr_offset =3D prev_pplhdr_offset;
+
 	/* no valid ppl found */
 	if (!pplhdr)
 		ppl_conf->mismatch_count++;

