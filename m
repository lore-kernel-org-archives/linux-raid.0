Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976587;
	b=ylHSp1dJEJ/UPoT5L/9TH4T9FS8ZbhdlUfOfygQYGyntVfmJCgvzwqp8p7+vZjMx8tHN
	 MovacQUv4ENNB2QdVqmqwzw4nWUTviUgAMcH4WF+BMZZprreCzlh8cVdHkweIiZhL3LZZ
	 QrI3eqH7wKepUeltM4bARn3ouI4Y7Oqvk3pWd00RZuY8h30c02z3gfjx+uWh2OoS/I4z2
	 /VoRxFkq+UFyU+s8OWKLnDWoDaGnAKkLeaxfYAO8Kpzfp4VHisFn0sjbokjZfmBGX4Ac3
	 PkwRXiWpeiDRrXa/rdUuzkUlIJOvvoSsamewA8YH6YUj7MJj1VJPiRTmDIdemtG2qng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EZ8shZAJrjOTdvM26pPDD1lKZln4M11mHcEZRQ8BgLw=;
	b=kONIEYmEK6K10lvbPKOZYdRx0QbpiacRMsiKuhU8pg2bjfIm0/GmHwLhrYHGpEvfl4P3
	 lsmqWxgWYo/e4gd+dRM8G+vPNblP0WaIvPcV2+w7p6E5dkJh6TEviA81zibZH0liZIyTp
	 CT2TjbXjDk5IN+/N38e50fsnjiR3jjUNb6z5MfOJ5U2KTf830a72gCYc3m4jntK7IXOFR
	 7yXqevcrOovVHlfCTmuMD5XeiLuCnqwx3BBLVaX5DdRryxaO/TLHzRuw9fIF3Ckd2fQkg
	 o8rjK/dDAVK0Xn8ZVN+TRQgQDhiddzslxDFU9mRWw57/m1dfX60CS8kEzXdoD3uWU3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oc0GLhT2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27947606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 08:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27947606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oc0GLhT2
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso711450a12.3
        for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 00:09:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976585; cv=none;
        d=google.com; s=arc-20260327;
        b=lIWRbGDUBXDRrrZQ2pgV2TWxHRGcGjhE1pwAB6P8NQXPBZwGH+Xl69+YRJ0oczFsqd
         Z+PAhE63dRNEyW2DVsr/M2TJbKYZjQ8YLxWbirEvMJKyZ1bdaRohZxUBiOgy4f4/kWz2
         h3KoOaimt7KRFdWZnxxSoQ+9LIcfpkeWZIpSL2eS+LlG+8ZHLqI6PLUWYZ5Yw+++tk4e
         KCC859fUCd8Z5Sg58p2cpHBu3gnQptyKrcvL3emePjon51HBF7UopsxZb/Pac4hf3Qi8
         DVubPwfDTH+grYdY7WtqAlRc3qLN7VYv+KnSQyohxZCrDrLak+byIiE9h0Py/Hg9hZzE
         dyCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=EZ8shZAJrjOTdvM26pPDD1lKZln4M11mHcEZRQ8BgLw=;
        fh=LVCKcnhzI6kd/4WCb7JKTGRNRp6XITB9YyNhMjSGTuk=;
        b=j/lu7aZrDtAcDZJN27UbUnUfmPHruIKT4pf0OlrXtRbm4A/bs530mQp/JRttU0vy7D
         oj8gjtWnT8SnUVsE9nv2teCfT4maXzs1a4Jvc2aa0BrQ2Vse+WLB9m3y9jFPfThgfqd8
         zZ5yWX1W53tOyc/p4zBIjg3Gb7KLg+E+/heopAHy8wPyIVnG2C79lZ1PxdsoJjxdmm/c
         WkGnMNUXAPpUVocPASmv+h2I7VUSWS3gAOj2zKuGkfDsWZBZv3DehS7KkGjqWtMwISob
         p6JMOnpkDbkJbO0NM+oMXq13JMy2rfiDxwMLS5qU06Ueh/rFG04G0taLzZXOsidxCCT4
         kwDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796976585; x=1797581385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZ8shZAJrjOTdvM26pPDD1lKZln4M11mHcEZRQ8BgLw=;
        b=oc0GLhT27FBbwwPWGyDNCFHhVqV3sqGkwG2DwR0GHLDrGDk2Tmu5P5tQKberR9rDwM
         56bvOqLamGVAvuQSeGkcZPLV9//EYxSJbB/RRk8P4zqANt+qz9N68cwI61t79GO4MD/i
         NYIOKVvar+n7lnzbVAg1MRLX5wD5XL1QnFq60/SQJFnk3dBwRVj52tDrWpw8pLaOIdfC
         jvNAj1Kb6IsXrJmcl04n+8zurELKudBd6apa8zB50HWVJ8w0gx9QTSOhlRhVEy89g4y/
         kOjMsK92BVDgeyXyZ6ylTNvksXtqdh0TDjuGMlva0NoyTtOTeeDbfIkHjIlZqshAg/Ao
         vWrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976585; x=1797581385;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EZ8shZAJrjOTdvM26pPDD1lKZln4M11mHcEZRQ8BgLw=;
        b=k75UtxgHn61JNGKtnHXzTKZCSR5zGNLKgNCl3qJ1UZvu9r9DDfq6psCdUYGNlqWWY1
         JG/GV4gbGngq4LE/ptNxD7ecdYgeb61bfAdPaoI2hKau40Sc2pSfQhRoMEEPsonKRKwQ
         C5yFnFVwrKUT0wU1fKlop8G3EjcY3HMPO3oUGTx3fckBGBpkXBqy13lnmp95FU1TOvJw
         cOvpMwXSuOt3rcCVtf7iaIeCcb4MQ6GgLiFpmHf1g0ilXNV12aVFVKXHJCRfaAHSr+6Z
         dwYmOtfVvix4I+PE3f9ssRn3qO8nEYfLdFVCsVarqp5N6BY5mB51ydjq38jiF/rVwOZ2
         l8Aw==
X-Gm-Message-State: APuU4Z/eGyVrSEkGDetITIhwT8N/viYE02XBr97tE7G3SnkNtV7Q2bF9
	khhczfeULkrU/nGQ19XT9L80vlh2J5j4CsHNyRkH+y4FnhETXm6YbWREKLk/k4m0RdT05r6ft3e
	oe5xyALpVxe948YPIXeFtAsSN62/ljB20zyOP
X-Gm-Gg: AZFdTZdrLCAyNgbYQDpce3m+mC8Uz9HPMSCJ7/jLQgLHZNpu8poE3tpuVjJx/hvL30O
	2TvwqjsvgClDxTa1pVan0iNyWYoGW20Qs84I/x+719crw96INzvDJ34oFyhBMBxx4DQThGsbRAz
	Fn58w5tx9/7OM7/ZF6Hb8BXnMBJosUwe/CE42hy+F3NjcECHYNQCbKky0K8N4dg1kAbMg+B4WSU
	xks9kO8off0rVEHuTlRWTCQm5XFmwZCoSaywV7+JTR1w8guI9tXVlwJxEguNkggHOx+P+XjOwdV
	yGO5p8lFL1XY3wEo4OT6n1DKrsPuOqVwJHQzeZjWJOqnX2V3BWcVhIrfN6PIw/437I3fkrglNjQ
	lS/114AMbNXEioqu3sP+RNoPw2bIOOMnPERNjdw==
X-Received: by 2002:a17:907:3e84:b0:c2d:c739:30e1 with SMTP id
 a640c23a62f3a-c55d1195c51mr128497166b.32.1796976585218; Fri, 11 Dec 2026
 00:09:45 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Anton Gavriliuk <antosha20xx@gmail.com>
Date: Fri, 11 Dec 2026 10:09:32 +0200
X-Gm-Features: Aa3M54rX0Ks-w5VYv2Aip_d1pshiuDn-EhqGmez7CKfL69k-7JhiKNgN810TNZc
Message-ID: <CAAiJnjqJ3eLksMwfqJ2Dc9KsATVfbaO7WWKuvBWJ23sqBG7QFg@mail.gmail.com>
Subject: Proposal / Discussion: Integrating mdraid-kmec features (declustered
 RAID, N-parity, checksums, performance, write hole, snapshots) into mainline md
To: linux-raid@vger.kernel.org, Hiroshi Nishida <nishidafmly@gmail.com>, 
	artem.blagodarenko@gmail.com, Miroslav Cimerman <mc@raidlab.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello

I have been debating whether to send this message for a few days, and
finally decided to reach out.

I have been using stock mdraid since 4.1.  Last few years huge
improvements are coming, such as lock-less bitmap, performance
improvements, dozens of fixes, .....

However, as storage capacity and NVMe speeds scale, stock mdraid still
faces several architectural limitations:

1. Dedicated spare drives instead of distributed spare across all
members. Today, when single drive could be 100's TB, how much time
stock mdraid rebuild will take after replaced a failed drive ?

2. Maximum two parity drives (RAID6).  With large number of drives
(for example >16), even with RAID0 over 2 x RAID6(6+2) any 5th drive
failure means data loss.

3. Lack of native CRC-32C integrity check-summing and self-healing.
Relying on dm-integrity adds management overhead and must be
configured on every block device prior to array creation or disk replacemen=
t.

4. I have played with mdraid-super last week days & nights, with PCIe
5.0 NVMe SSD in RAID6(4+2) it is twice faster (27.3 GB/s hardware
limit) on sequential write even with single thread compared to latest
stock mdraid + latest mdraid patches on latest 7.4-rc kernels.  While
random write still needs improvement.

[root@mdadm-super ~]# fio --name=3Dtest --rw=3Dwrite --bs=3D1m
--filename=3D/dev/md0 --direct=3D1 --numjobs=3D1 --iodepth=3D64 --exitall
--group_reporting --ioengine=3Dio_uring --runtime=3D30 --time_based
test: (g=3D0): rw=3Dwrite, bs=3D(R) 1024KiB-1024KiB, (W) 1024KiB-1024KiB,
(T) 1024KiB-1024KiB, ioengine=3Dio_uring, iodepth=3D64
fio-3.43-68-gc29f
Starting 1 process
Jobs: 1 (f=3D1): [W(1)][100.0%][w=3D25.1GiB/s][w=3D25.7k IOPS][eta 00m:00s]
test: (groupid=3D0, jobs=3D1): err=3D 0: pid=3D21809: Thu Dec 10 18:56:06 2=
026
  write: IOPS=3D26.0k, BW=3D25.4GiB/s (27.3GB/s)(762GiB/30003msec)
    slat (usec): min=3D2, max=3D1541, avg=3D23.85, stdev=3D 4.97
    clat (usec): min=3D654, max=3D6073, avg=3D2437.77, stdev=3D452.23
     lat (usec): min=3D684, max=3D6115, avg=3D2461.63, stdev=3D452.30
    clat percentiles (usec):
     |  1.00th=3D[ 2245],  5.00th=3D[ 2278], 10.00th=3D[ 2278], 20.00th=3D[=
 2278],
     | 30.00th=3D[ 2278], 40.00th=3D[ 2278], 50.00th=3D[ 2278], 60.00th=3D[=
 2311],
     | 70.00th=3D[ 2311], 80.00th=3D[ 2409], 90.00th=3D[ 2671], 95.00th=3D[=
 2933],
     | 99.00th=3D[ 5014], 99.50th=3D[ 5145], 99.90th=3D[ 5276], 99.95th=3D[=
 5407],
     | 99.99th=3D[ 5538]
   bw (  MiB/s): min=3D24996, max=3D26750, per=3D100.00%, avg=3D26008.20,
stdev=3D454.92, samples=3D59
   iops        : min=3D24996, max=3D26750, avg=3D26008.20, stdev=3D454.92, =
samples=3D59
  lat (usec)   : 750=3D0.01%, 1000=3D0.01%
  lat (msec)   : 2=3D0.07%, 4=3D97.01%, 10=3D2.91%
  cpu          : usr=3D61.91%, sys=3D4.17%, ctx=3D652293, majf=3D0, minf=3D=
8
  IO depths    : 1=3D0.1%, 2=3D0.1%, 4=3D0.1%, 8=3D0.1%, 16=3D0.1%, 32=3D0.=
1%, >=3D64=3D100.0%
     submit    : 0=3D0.0%, 4=3D100.0%, 8=3D0.0%, 16=3D0.0%, 32=3D0.0%, 64=
=3D0.0%, >=3D64=3D0.0%
     complete  : 0=3D0.0%, 4=3D100.0%, 8=3D0.0%, 16=3D0.0%, 32=3D0.0%, 64=
=3D0.1%, >=3D64=3D0.0%
     issued rwts: total=3D0,779942,0,0 short=3D0,0,0,0 dropped=3D0,0,0,0
     latency   : target=3D0.00ns, window=3D0.00ns, percentile=3D100.00%, de=
pth=3D64

Run status group 0 (all jobs):
  WRITE: bw=3D25.4GiB/s (27.3GB/s), 25.4GiB/s-25.4GiB/s
(27.3GB/s-27.3GB/s), io=3D762GiB (818GB), run=3D30003-30003msec

Disk stats (read/write):
    md0: ios=3D22/3107330, sectors=3D2816/1590952960, merge=3D0/0,
ticks=3D3/7435440, in_queue=3D7435443, util=3D99.70%, aggrios=3D8/3119769,
aggsectors=3D945/399330312, aggrmerge=3D0/0, aggrticks=3D0/2057922,
aggrin_queue=3D2057923, aggrutil=3D90.42%
  nvme0n1: ios=3D10/3119769, sectors=3D800/399330312, merge=3D0/0,
ticks=3D1/1165821, in_queue=3D1165822, util=3D88.97%
  nvme3n1: ios=3D10/3119769, sectors=3D1280/399330312, merge=3D0/0,
ticks=3D0/2883310, in_queue=3D2883310, util=3D90.41%
  nvme6n1: ios=3D6/3119769, sectors=3D768/399330312, merge=3D0/0,
ticks=3D1/1489711, in_queue=3D1489712, util=3D89.38%
  nvme2n1: ios=3D12/3119769, sectors=3D1536/399330312, merge=3D0/0,
ticks=3D2/2496204, in_queue=3D2496206, util=3D90.42%
  nvme5n1: ios=3D2/3119769, sectors=3D256/399330312, merge=3D0/0,
ticks=3D1/2078215, in_queue=3D2078216, util=3D89.90%
  nvme1n1: ios=3D9/3119769, sectors=3D1032/399330312, merge=3D0/0,
ticks=3D0/2234275, in_queue=3D2234275, util=3D90.38%
[root@mdadm-super ~]#


5. RAID5 supports Partial Parity Log, closing the write hole in
mainline RAID6 requires a separate --write-journal device which must
be not slower than RAID members. md-kmec addresses dirty degraded
starts on RAID6 (m=3D2) without extra hardware via --lost-list and
targeted metadata stashing (--lost-list=3Dstash-meta), preventing silent
data corruption from torn stripes without stashing all file data.

6. Native snapshots in md-kmec allow point-in-time block-level
recovery and consistent backups directly inside the MD array, avoiding
external LVM or device-mapper layering and complex snapshot
orchestration.

By merging stock mdraid and md-kmec (MD k+m Erasure Coding,
https://github.com/scopedog/mdraid-super) we could create GPL-native
alternative to OpenZFS without the licensing friction or out-of-tree
maintenance burden.

I clearly understand that such work might be complicated, but both =E2=80=
=93
patching stock mdraid and mdadm-kmec features do exactly the same
job =E2=80=93 enhancing mdraid.  So merging them into a single, all-in-kern=
el
powerful RAID engine definitely makes a lot of sense.

I am not a kernel developer, so I cannot write the patches myself.
All I can do, ask all of you and assist in any tests on the real
modern hardware (AMD Zen 5, PCIe 5.0 NVMe SSDs).

Thank you for all your hard work maintaining and improving md.

Anton
