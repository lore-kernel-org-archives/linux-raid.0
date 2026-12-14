Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279117;
	b=PXlJcLRUV52tVRYRk+L5Gzbto7LVbmTCULUM6nMm3d3qdWZNWwuwlqjnCF6tZeyXMQ6G
	 KR8x3VRmynjuEoOiXHmcjBFiZvrHUL48ZYlHeJx9ZxbpOOiZU4DdhLafECcrtdCxw1eZk
	 bzbvoyD5NlDRIc00gIsqDyeR59Q7sP0rwoeVOHawA/Z1Ot0Mict/U7Os4fGy2WsFpsHcO
	 +yFYGw26TpiLoaX7BJNJl2cdfsT6xEOqymCMiP85Sr0X/fLhN+XbHo17fvEESnh75ePgk
	 MFEDM+wyfiohX607i8VPSZEgpldTse28CLAjELW7uTkOJSdnrWkymofLwt51Gb3U96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2TzHSJ5m7y9FB5HNbV35hOZQ+iZN+Q+zsT70QMIM6IY=;
	b=WPfWcfDkzHEgZPoNWaQTYGVVmOZf/LgC2FipsjT1eW89WeKjURyd47MDndzqDp5Y8ioE
	 RF6E7TVCGc+ZyXbiCDCQdmx9yPslpZmo6t5Y26zB6zIHCz2YPc5ys7TAOaUH2CQN3NSRo
	 yxwcGvzFAOr51mlhdJQmn2kUFKtrS+Pr0xHFyLMjke9kfqeXhbvEQNyNZJ4766Hr3fb90
	 /BJZM10GtPMn+a8hBJ/qvP7v3QKVJS/diX49rUNvR2CtGuegEQpy5xu3InCU5BKcG2fdp
	 g0IoR3Nb3YrPmb1A53nakL2c0OgjPbDEbKViqOGqUIly3XXko4zIt1tqVRFlMd7S7mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWsx4eeD;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45A1606A31F
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 20:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWsx4eeD
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53634b8328eso33391561cf.0
        for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 12:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797279116; x=1797883916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2TzHSJ5m7y9FB5HNbV35hOZQ+iZN+Q+zsT70QMIM6IY=;
        b=IWsx4eeDVe7EXo4vBeZFXdCIS0d94a9npPmTcfGg9w9vgMG6vEsq1wIwhHa65p75q9
         szlysrudsqJZI9UGUOcvqkKC5LpIVGSS9VR0RtlR4RjRvncqyePKlD8NO9jADCU24M7k
         6GY3v9tpGQk9WYSY0suVYsJB6m0OIdrd7bQt+v+G+7oISXfe2X+zAYxlkvMOzCzrgahn
         3LXuOIf9zBvFfRd+I+eIKjB2BqWSbp4Us2PMAUF6BxMMdBQNDzsxdTi6jHfmFZZAXK4A
         Ry47Xtf5YTdLD0zVgaWbmLCEC/Ed34cs3QiO+Zq+TmkVXomcT5t2m7SnVa+Ud2GGW80a
         T3+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279116; x=1797883916;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TzHSJ5m7y9FB5HNbV35hOZQ+iZN+Q+zsT70QMIM6IY=;
        b=oCSdLg9mUe5nj02GoN94XQTI+llcwF3U4wXAPATCzWlb6DbclEWEkWwLGxrLsMoxda
         03EN3E8vyfRq+MwZ6vZVX7B66d1rV2c4J6LOXhcKYl7uRmr9z0CPaImqWU5SWd5JeF76
         yW0KnB/omgLe7r8DJg13jkSc346EPT5Bon9FPZ80kvS2zj0Fq2ecItrrPFnmtGHZrtjX
         YsGZ6SH3I5q4WGeivU59ty8wx0jIlLvLWNDU9/IM192DBKsRVetptb+hrrDsMZv7FDp/
         4e6ObOqerU+S4ojXzjtKUP/XmVGF8beAXPxZ/MH8f1GD/9EiZYJa/G8ttSeQtibbxIEu
         QtUg==
X-Forwarded-Encrypted: i=1; AL+hErEhFrW7rWWr63KTatIysZy+W10DYVhq15Wnkbgs3AJlJjZiWtyGSlyIL8+YhCdTdvIxsoeGXN2K+uRm@vger.kernel.org
X-Gm-Message-State: APuU4Z+kHcu4JYGrruHTvbmMGVlEYygjrfEVFEdlYfFeYBHD1nq7Jvw4
	VCsj0kJtigtieQY62pZyBGRAlkahVAL8agyBS7EiHJsyeq37DGN8KIhEeN87Unx/uhQ=
X-Gm-Gg: AZFdTZd7eufpIx5MybYdhiLgFLdYh8U0Nw63phbHr8NDjSWtTBnHeSoLazmKnOf800M
	0g9UDWgpz3nyhqkIH4NRddcgP8wAsvmbvuKHLWRcpWdP6NoAV4g6cgffqHJEaLyN32l34ufHxO9
	pT9FNki2FYKOJToI5MpcUKgUf8sjKpjxuNXy8KJuFhETNmUYT9m1Yn9RGPhqzIMY2sX9uBlRj71
	VEuR7gTkofEwdTZgMlBR1KVN0nPNDyjVIVvozr8RWPKbWLuRqS0qS5CUTuvDFo6iinVXTRUTVyu
	vxIchsIt1KYU4XgB/sjg4vLPbrjOYW8/XRoctL+V7lEAFAPzTARrMXOlkj2bOZOwLhyJ0O88iCH
	f/RKQLD4pOTbNxB5jNikkaBxB/HX9RvK/pS1RtMSK4fMQbi5blOO9K5w1JqooSgcxI/kgB9m38q
	sTVOE5ccsN4gW/rQQICKaJQa3HzVZuhIwQRYlozXTzoPJzZYSMWR0Iu/e78swbM3o3aU6gNyElI
	Jl4kE96ixePxOK1bD8zzbvhtxkHuYjwjSqtyCbyGOhux33gBQn7ckIMSRFqIuOO2+1VtspOrjaW
	i56UvOJ8EqoP1od2t2uEAYGT1A1yHakA2Io=
X-Received: by 2002:ac8:5a14:0:b0:55d:33e9:59c with SMTP id d75a77b69052e-55eab58c6ccmr141554591cf.15.1797279115491;
        Mon, 14 Dec 2026 12:11:55 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2fd28c16sm50081081cf.6.2026.12.14.12.11.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:11:55 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Yu Kuai" <yukuai@kernel.org>
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>,
 "Li Nan" <magiclinan@didiglobal.com>, "Ni Xiao" <nixiao@fygo.io>,
 "Xiao Ni" <xiao@kernel.org>, <linux-raid@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] md/md-llbitmap: make dirty infection opt-in and sequential-only
Date: Mon, 14 Dec 2026 12:25:43 -0500
Message-ID: <20261214172543.b00ed00b0826cf8a@gmail.com>
In-Reply-To: <20261210085356.413116-12-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-12-yukuai@kernel.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux v7.4-rc7 and stable v7.3.9, creating a default lockless RAID1
array on 4Kn disks (or on ordinary 512-byte disks with
mdadm --logical-block-size=4096), running a short sequential write, and
stopping the array corrupts the bitmap superblock version on page 0 so
reassembly fails with "unknown bitmap version 33686022" (-EINVAL).

When io_size exceeds BITMAP_DATA_OFFSET (1024 bytes), block 0 of page 0
spans bytes 0..io_size-1 and includes bitmap_super_t. Both
llbitmap_set_page_dirty() and llbitmap_infect_dirty_bits() iterate from
block * io_size to (block + 1) * io_size, overwriting 0x00, 0x01 and
0x07 bytes in bitmap_super_t (including sb->version from 6 to 0x02020206
on RAID1 or 0x03030306 on RAID5) with BitDirty or BitNeedSync.

This patch makes dirty infection opt-in via seq_infect, which hides the
bug by default once merged, but does not fix it: the bug is still hit by
default on v7.4-rc7 and stable kernels, and remains reachable whenever
seq_infect is enabled with sequential writes in block 0.

Clamping the scan and infection start offset to BITMAP_DATA_OFFSET on
page 0 in both loops avoids touching bitmap_super_t.

A minimal reproducer is available privately to maintainers on request.

This was found and reproduced with AI assistance.

Peter
