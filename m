Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795919986;
	b=b0gFCrc4g2rYPyDkDs+/BZ06bWNBkFy5GzOljMjfIjfCeIIQSaJTVuE8JH+xRoMDcxYQ
	 3qktCoseBMbzPSLqom78e0fb1xEn3LoDVw4TBA1HEsI3t/blqqpgcWsN2iOVF2hBU8MU5
	 Jgw/TLUsXEnLcDlPt6Y5OIyM4KfWIZIvdnFkguuLwXxZVyuh/YjC/USD8Ak4yJIRVI6vR
	 8iZcZZGc2zPl+7Tk6xDJXhhJRQ+krEXx6IUujS+qk86mWr4f2UppzJQItIBIiGjesWxPo
	 cPMmE4MFiz0X+vPexMUsMb20gU4lRPfBJXHCRrfHuqN/l+J24UT3WbYuOSf67a1aifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795919986;
	h=DMARC-Filter:DKIM-Signature:Reply-To:Message-Id:References:Received:
	 Cc:From:Date:In-Reply-To:Subject:Mime-Version:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Content-Type:To:X-Original-From:User-Agent;
	bh=oHPAZh3FQa77CCe5DNlXdO4BQe7qWKkc17j/l+acaz0=;
	b=0A95U0jFy8QLTjr9SfspEGq4BorZAHs7HLDUihH3aJeJ+nsGuDeiVTIlPBlNnxbTwEI0
	 tnXl3GJnW/85eMZqEFHsi6B8lmOaRPmzCTSwSAkjz3CI/V8rS4dvBaZhoYg5jP8HjqSXG
	 g/V0+s5oAzfdt+LGCjdrLt/5Rav0D9MzWqWnNylXFsPmqY1Sw0v6aMI/d3+GSVyq7S6HZ
	 PIibExJt575aAaU2kVrRWFq1xhp1ZfUP0XCmGJPtRt3Xb5trAk8EfSSgQ6b8311SV7SQY
	 3yvXhASEldli9DfPwEIxbCyTL/BDtrhB5hdXCl+ZdapNBvUopLEpUsuJE/ItM7WRCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=OkTYXlOr;
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AB1606A325
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 02:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AB1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=OkTYXlOr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795919976;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=oHPAZh3FQa77CCe5DNlXdO4BQe7qWKkc17j/l+acaz0=;
 b=OkTYXlOrDy95mhn3rwRQgX//RpLAF1Rq0jew19bPGUQu7Qs4fHAyCY7RnPjmUj4WtEXfjD
 FT5ZCm34JdHBeW1jHqiYMiA2RTxjaIXyRd5Ynp03KcMT6gV6/Xxn4OyasaOmHKWu7m27Gb
 J9XAjDjSb/59Du3JUphlPGeiFLfl/yhTPGUIleOReLU7YVpKX+5dfiBcEqt+BdD2s/kFGj
 TpS9Plv3qk6hZMFQnNrUnlJZh9noPJggZPomMkov80cngVa08eEhMXFt1dtcUGQ45bSWBz
 9I/T+TOWo8xrTD/7HSlAo2UZQSfTtlsDM+88N1dEp1WI6a0w6rzsmRVSHxqB7Q==
Reply-To: yukuai@fygo.io
Message-Id: <7cae17a1-1094-435f-9426-c282b68894f5@fygo.io>
References: <20261120210833.625156-1-kovalev@altlinux.org>
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 02:39:34 +0000
Cc: <linux-kernel@vger.kernel.org>, <lvc-project@linuxtesting.org>
From: "yu kuai" <yukuai@fygo.io>
Date: Sun, 29 Nov 2026 10:39:30 +0800
In-Reply-To: <20261120210833.625156-1-kovalev@altlinux.org>
Subject: Re: [PATCH v2] md/raid5: reject an invalid chunk size when continuing a reshape
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b0b9067+a572ba+vger.kernel.org+yukuai@fygo.io>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
To: "Vasiliy Kovalev" <kovalev@altlinux.org>, "Song Liu" <song@kernel.org>, 
	"Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, "yu kuai" <yukuai@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
User-Agent: Mozilla Thunderbird

=E5=9C=A8 2026/11/21 5:08, Vasiliy Kovalev =E5=86=99=E9=81=93:

> raid5_run() handles an array that claims an in-progress reshape
> (reshape_position !=3D MaxSector) before any later chunk-size validation.
> It computes
>
> 	chunk_sectors =3D max(mddev->chunk_sectors, mddev->new_chunk_sectors);
> 	new_data_disks =3D mddev->raid_disks - max_degraded;
> 	if (sector_div(here_new, chunk_sectors * new_data_disks)) {
> 	...
> 	sector_div(here_old, chunk_sectors * (old_disks-max_degraded));
>
> The disk counts are checked earlier in this block, but the chunk sizes
> are not: the md/chunk_size sysfs attribute and a v1.x superblock can set
> them to any int value. The divisor is then zero for a zero chunk size,
> and for any product that is a multiple of 2^32, since sector_div()
> truncates the divisor to 32 bits, e.g. 2^30 sectors with four data
> disks:
>
> md/raid:md0: not clean -- starting background reconstruction
> Oops: divide error: 0000 [#1] SMP KASAN NOPTI
> CPU: 3 UID: 0 PID: 1414 Comm: syz.1.18 Not tainted 7.4.0-rc1-next-2026110=
4-alt-syz-box-drivers_md_bcache #1 PREEMPT(lazy)
> RIP: 0010:raid5_run+0x5a8/0x27b0 drivers/md/raid5.c:8116
> Call Trace:
>   <TASK>
>   md_run+0xea5/0x2a00 drivers/md/md.c:6808
>   do_md_run+0x32/0x660 drivers/md/md.c:6909
>   md_ioctl+0x2ab2/0x4040 drivers/md/md.c:8541
>   blkdev_ioctl+0x5a9/0x6e0 block/ioctl.c:798
>   vfs_ioctl fs/ioctl.c:51 [inline]
>   __do_sys_ioctl fs/ioctl.c:597 [inline]
>   __se_sys_ioctl fs/ioctl.c:583 [inline]
>   __x64_sys_ioctl+0x18a/0x210 fs/ioctl.c:583
>   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>   do_syscall_64+0x112/0x630 arch/x86/entry/syscall_64.c:89
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x00007f562441a40b
>   </TASK>
>
> Writing 8 (bytes) to md/chunk_size, a non-MaxSector reshape_position and
> then RUN_ARRAY on a raid5 array is enough to trigger it.
>
> check_reshape() and raid5_start_reshape() already reject a zero chunk
> size, but an interrupted reshape is resumed by raid5_run() itself and
> goes through neither of them.
>
> Require mddev->chunk_sectors to be a power of two of at least a page,
> as setup_conf() does for new_chunk_sectors: max() lets a valid
> new_chunk_sectors hide it, and setup_conf() copies it to
> prev_chunk_sectors unchecked. Also reject a chunk size that makes either
> product overflow int.
>
> Found by Linux Verification Center (linuxtesting.org) with Syzkaller.
>
> Fixes: f67055780caa ("[PATCH] md: Checkpoint and allow restart of raid5 r=
eshape")
> Cc:stable@vger.kernel.org
> Signed-off-by: Vasiliy Kovalev<kovalev@altlinux.org>
> ---
> v2: also validate mddev->chunk_sectors, which max() could hide behind a
>      valid new_chunk_sectors (Sashiko review).
>
> v1:https://lore.kernel.org/all/20261120184801.614123-1-kovalev@altlinux.o=
rg
>
>   drivers/md/raid5.c | 12 ++++++++++++
>   1 file changed, 12 insertions(+)

Applied. This is a corner case and I don't think user can really reach this=
 problem.

--=20
Thanks,
Kuai
