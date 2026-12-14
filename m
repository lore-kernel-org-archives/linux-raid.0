Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207144;
	b=xKOmtt5SSdtueCnkQHUl/VqKEI2FrAmL9s+om9mgYGflM7bYL2dYXzfTuyIvdZW96sym
	 DZChWMYDenUjd6RIpFHFdxQIwOCFfnxfZkfKya5hl15nfMG8o7v0Nrctc+ZmY9jc3I63A
	 oMCMXkWp0dUgP4r3LuAuV6Lc0GfpvzHht5NnyANCVGo1goxBDEqp/uKFzBA0nEXZliHRk
	 ZLpPFsIPindOEZN6fYnaVRkmuZvCX10NgzElhuKge71H9/VsThRP+Ju10nPiIs+OfSpmL
	 uc4O4JDmb10aLkALN53po5pSDxc390EBbaadiVGq8WIyNVU6HxBQlo7KKMZMq/lqO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=TB2jVunvvMzixAmslZTbS2q6ShUs4oetwSNjYiJ/oMc=;
	b=h73BJ/IqAuvrjIo/5gs1TAZwAKorzayM4KwxH46UHaPo3sn5lea23tyLQzjNH0K3wKus
	 e7EYVMhqxwSu1Y+U2xnIuu1qC2BtMNTVmINGtl9BbxNed7oZVphwNRcPTJnII7OiHo5yR
	 o0BLJPYEe4c7S94VgtXPBULvvsOrnZLumF9ar+TiZo70cYBtS3KEGWB9V+dkWsh/8yr/G
	 GI70usLKxT4cDfupDnSqp61M1mzMmM3TrmzONNuDsTXjW2QoQiogA99/+4cdLVWsELnwg
	 Eb8kca0uH8C7BjxHf5R1jPb8Md3r+ax14T0ihbMJhJyzTFEdxLK2VTFmriaSC3X8FAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1d4duju;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D6A606A327
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 00:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D6A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1d4duju
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d60183f9so4156446c88.1
        for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 16:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207143; x=1797811943; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TB2jVunvvMzixAmslZTbS2q6ShUs4oetwSNjYiJ/oMc=;
        b=k1d4dujuUwc/jsD5yoMo5oW78cbBLwWJY2aZy6dpNntYxizs0Rr26SxZq2RwBJJFga
         OXej6Zi383hokqQHQ9pZQQqSKsmmq38rsfyD9RjJMDylKlcJoSrOwIAYFZuUAz4SZsWe
         0SDfNole7zNgGVV3iwAL2Sq+kKQVAZMoCNyT99I6JrNjbgUsO3aQyYuDbWSKC+cPcovs
         /Sd51pzMkirfqWhCjhaqok89xDk2VpPBXcg+showZGTh23frgZPc1oO2FYTauFu5Ri4s
         nHZ/IlJ2gxuDYRmp/H9k7s9G0y7uT5K4mSYU2jsS0halarbuLe8i844aSdJwFMIuHiZp
         IWoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207143; x=1797811943;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TB2jVunvvMzixAmslZTbS2q6ShUs4oetwSNjYiJ/oMc=;
        b=oYlkeRH2lTYGoWlGcZOjfMq8yq2qnZq6Mn1oRDGs5Vdw+2rzleP1LU99cFKoOxNG5y
         /DFqDdkDUtOrkLBUbaT0JxpcxobakYE/2iE+OhtowO5ONVqqK4vJRFXED34snFzTCbPm
         8GyU0Uu7Cn2HAPOaf7t9FEl7mXHnux8ADs77/bTbhLa7VwUzfWrkXERyOhfa69gFjIw9
         unIXODaOfxG7Zsb+X0RXeJAicZhk0VjGNbMgtIVymxAwHnYe+CdjpooBQtT+4phPxsJ5
         fozbv2/J9Y90tHVqvRSDA7kv6lF+W3L0+IqLzl0AeYQbsnmruMm02Q+W9IMjIfJrhcLX
         FDhw==
X-Gm-Message-State: APuU4Z8fKc5vFO9L8bWvh0e+poKhzHwo7tD6SSjbdXd1szjSDLxbQHmq
	qSjfM7UqrbMooqfXyE547l7DzBjWll3y4IpZiiKzsd/ZdDXGJPJNBfBr
X-Gm-Gg: AZFdTZeH1vTwXPuZhpxkHB5mCvjgZc1VyTwgDNZuW6aeW42I9/f0gl+ytx1RrcCFWgw
	ACcubKjBUWkoffSy1QKyr737MhPgdI1Ofp/7/8HMvGjB1qZBwzo/CoGC0dolWDDtyOxfcgJMErv
	gch0kygCvJgjyfbla0EIMZ3K83GSz8wqib8wR0bJufQ6bPioomFHwmMF7TTUpTYInEXn9upApz+
	JTLBr3DcfdRPZ2R7n9SYaDGA88V5ys4VcrbZVRU+jakZe5+bt0lIwDAPoQNAQnUoPyRsgXi9Bo3
	BpDNIkjEKoOVwBNWaS0BknaxEncueDB2QAxxgPJeEkyt17CXm1BIbl5MfhR+7qziwEYIp/wrSf/
	eZX3sVPIyrAV/zX5MJ7QadAQNY04AtHA7rPDqrdQd6ugCuBzmsqcsheigxoB9fckoRyOkXiDpmn
	UvvImRnP/uMSRqKjvdyOYdXNphZw8hpgl0EeVbvq8/LkeRRbtXlnZdL1dmaUP7DGrAbEAc5yXn7
	7WsUTENKYv+Aa875g3JuHFekqVIbBHWYgcq0vRwvR0OxB40iD5CVIswGNrPxkS9/b8//pwiYjDM
	hG9qwDBTLH7ZUj84gt7lbLr0rROWAXFwYmaiPRSJHHbV7MmBTGXfva1zGTaoU0C5jXq7mu06Ka6
	h/9RDbsWKRhFTQZL/5KPRVzvG+6FXwvXjppFlTZm5/AwNzltZDC36uEuq/0Bzzh7KnU73DvmC9V
	ABL6OttV5YMZHtI0vn/1yg20FGjjyXx1ewC8fflSlWLbIL4I9SN8TpRYCs2MQOpMZjq3TeNckf8
	oOAFpc=
X-Received: by 2002:a05:7022:b058:20b0:18d:5ef2:1644 with SMTP id a92af1059eb24-1b621b7430dmr4030842c88.30.1797207142588;
        Sun, 13 Dec 2026 16:12:22 -0800 (PST)
Received: from runnervm5g69j.5lz0mn4j0sgetjgpn5va4d4zoe.dx.internal.cloudapp.net ([20.184.135.199])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b770a2858bsm6082808c88.6.2026.12.13.16.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:12:22 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 0/4] md/raid0: backport device count and allocation fixes to
 6.18.y and 6.12.y
Date: Mon, 14 Dec 2026 00:12:21 +0000
Message-ID: <20261213-raid0-cover-0@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Both 6.18.y and 6.12.y carry the same two problems in
create_strip_zones():

  - the strip_zone and devlist allocations use the kzalloc family, so a
    large raid_disks can request an allocation order above MAX_PAGE_ORDER
    and trip WARN_ON_ONCE_GFP() in __alloc_pages_noprof();
  - the device count validation runs after those allocations, so an
    invalid raid_disks reaches the allocator before it is rejected.

Neither tree has these commits:

  078d1d8e688d md/raid0: use kvzalloc/kvfree for strip_zone and devlist alloc=
ations
  cf5963d6781d md/raid0: validate device count before allocating devlist

This series backports both, first to 6.18.y and then to 6.12.y.  The
6.18.y patches apply on v6.18.1, the 6.12.y patches on v6.12.118.

The two patches are independent: 1/4 and 3/4 are the prerequisite
allocation conversion, 2/4 and 4/4 move the validation ahead of the
allocations and drop the now duplicated check.
