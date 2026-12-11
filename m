Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981565;
	b=qAqitw0KuxTGl7lqOkl/wND+tPbBgrMBvciebVrP2iouwOwJXz3I2YsOpIuDfx7B7eK7
	 O232lR3WHsslvg+H6tLPNiTwOVuaARwvNvV+khJPDG2X5/Vye2PzimtCgk2D7h3BaBbET
	 hsjJj04OOsySMcLrCWELsCsLHmQLz5QrgmQlsZeLQDafwxyIQpfC9CPcuhV3k9c6apyKx
	 kKwq43WMdvPbPduY2AGXlJ27vpjCAy0AfnKBJj+4KpcegeiQWNvaQwBCr1LLWl70meqRT
	 oWBLQySUKwHqofeKzVKwzng1quyG3JlIokEF1J3AGluXkrbmMQp8sgOGWHvn4op4btg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981565;
	h=DMARC-Filter:DKIM-Signature:Reply-To:To:From:Subject:X-Original-From:
	 Received:X-Lms-Return-Path:References:Cc:Date:Message-Id:User-Agent:
	 Content-Transfer-Encoding:Content-Type:Mime-Version:In-Reply-To;
	bh=CnAH3PSKKYwPYrvUWxVjnsjAtubqKwJHVt0ZnWq47FM=;
	b=dzDTVu0C2ldhRdL39DyFd69NeeeK+0mKaHzDuud35xB6eaSAOREnrxNSd9YXDsFoeqyC
	 BV7eWx/OVhsz2k4Yoxm80/Kxn+xnmTuObo0M2PpwsCtalfyxypBSV5cK14Zwep/OIpU/p
	 +oM2WuaLzN99lDG/Hf6tqEM3edzEee4EYBRkHAIXFu/9n+41WG7ZbXAd1NUzhHpkG3BvE
	 n9EA/rHBPCurjWnyO3rKdAN0xVEiPhFtw9vgBhR5FKdhsndR+HbNcdIyR/CeeQ6rvGjRx
	 fr5MAYmdmeqmAROxFC9cqpGaGWFx1NqKKgcv1fxVFhylhlF+h0sZVVx7nZZM1hoWisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=otKqQapG;
	arc=none smtp.remote-ip=209.127.231.48
Received: from va-2-48.ptr.blmpb.com (va-2-48.ptr.blmpb.com [209.127.231.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E505E606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 09:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E505E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=otKqQapG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796981554; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=CnAH3PSKKYwPYrvUWxVjnsjAtubqKwJHVt0ZnWq47FM=;
 b=otKqQapGMsk2TTpoDxaKpDaS+QlHXrxFLnZhA98SIGpNDD+pg8QJ61egqUqRqV+MtMV6EH
 thxobOp88rT6R5/Rk/YNlslpFsrqHExF0omQa5qCOvtF5rEOYg+Jj1WhWjdCheD6+L5e7Q
 FEIkFPS0Xt0vqZFOIjCkmaNimOH+mKkxT4lis2O6QBxWb0W7sh3uDUszSXtX2IbHUc7yth
 IiK83ta30UGJcpVZh0bXwHSl9EDMic378jItD8OdRdok1iCytqYjZJzlxNLK/pkPhQIVtU
 Y+Enmqqxvsy1Na3NpgIgdwoFSvFAiylhhzHyXWDjJVSZ+J0w/Eto6UDgVnGr0w==
Reply-To: yukuai@fygo.io
To: "Chandradhar Kumar" <chandradhar.2003@gmail.com>, <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
From: "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH v5 0/3] md: enforce MD_SB_DISKS bounds across v0.90 superblock paths
X-Original-From: yu kuai <yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 09:32:32 +0000
X-Lms-Return-Path: <lba+26b1bc331+5170e5+vger.kernel.org+yukuai@fygo.io>
References: <20261117092053.10884-1-chandradhar.2003@gmail.com>
Cc: <xiao@kernel.org>, <magiclinan@didiglobal.com>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<syzbot+9e3014263a35700ab49b@syzkaller.appspotmail.com>
Date: Fri, 11 Dec 2026 17:32:28 +0800
Message-Id: <62a27830-e5c7-4d38-9335-00e0b977f7af@fygo.io>
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261117092053.10884-1-chandradhar.2003@gmail.com>

=E5=9C=A8 2026/11/17 17:20, Chandradhar Kumar =E5=86=99=E9=81=93:

> The legacy v0.90 superblock format (mdp_super_t) embeds a fixed-size
> array of MD_SB_DISKS (27) disk descriptors (sb->disks[27]). Currently,
> several configuration, metadata load, and sysfs store paths do not
> enforce this upper bound, allowing mddev->raid_disks, rdev->raid_disk,
> or rdev->desc_nr to exceed MD_SB_DISKS - 1 and trigger an out-of-bounds
> array access in super_90_sync():
>
>    UBSAN: array-index-out-of-bounds in drivers/md/md.c:1740:29
>    index 124 is out of range for type 'mdp_disk_t [27]'
>
> To keep each logical change self-contained and easier to review, v5
> splits the fix into a 3-patch series:
>
> - Patch 1/3 hardens on-disk v0.90 metadata loading, validation, and
>    synchronization (super_90_load(), super_90_validate(), and
>    super_90_sync()), preventing the out-of-bounds access reported by
>    syzbot.
> - Patch 2/3 validates raid_disks and maintains mddev->max_disks when
>    configuring v0.90 arrays via metadata_store() and md_set_array_info().
> - Patch 3/3 enforces max_disks and MD_SB_DISKS bounds across all
>    branches of raid_disks_store() and slot_store() so out-of-range sysfs
>    configurations are rejected upfront.
>
> Changes in v5:
> - Split the monolithic patch into a 3-patch series.
> - Use 64-bit signed arithmetic (s64)mddev->raid_disks - mddev->delta_disk=
s
>    and reject negative disk or pre-reshape counts in metadata_store() and
>    md_set_array_info().
>
> Changes in v4:
> - Cast sb->delta_disks to s32 before subtracting in super_90_load() so
>    shrinking reshapes do not zero-extend negative deltas.
> - Check pre-reshape disk count against MD_SB_DISKS in metadata_store()
>    and md_set_array_info().
> - Update Fixes tag to commit 1a33a379e678 ("md: reject v0.90 arrays with
>    too many devices").
>
> Changes in v3:
> - In super_90_load(), also validate sb->delta_disks (for minor >=3D 91)
>    and active/sync disk raid_disk indices against MD_SB_DISKS.
> - Move the rdev->desc_nr bounds check to the top of super_90_validate()
>    before the mddev->pers =3D=3D NULL branch indexes sb->disks[], and che=
ck
>    desc->raid_disk < MD_SB_DISKS before assigning rdev->raid_disk.
> - Reject n > INT_MAX in raid_disks_store() to prevent signed overflow of
>    mddev->raid_disks prior to metadata_store().
> - Update mddev->max_disks in the info->raid_disks =3D=3D 0 branch and the
>    non-persistent branch of md_set_array_info().
>
> Changes in v2:
> - Drop early return in super_90_sync() so rdev->sb_size and sb_page are
>    initialized before sync_sbs() sets rdev->sb_loaded =3D 1.
> - Do not reset rdev2->desc_nr =3D -1 or zero sb->this_disk on skip; inste=
ad
>    populate sb->this_disk as faulty/removed with rdev->desc_nr.
> - Validate mddev->raid_disks and set mddev->max_disks in metadata_store()=
,
>    and move the raid_disks_store() check above the reshape/active branche=
s.
>
> Chandradhar Kumar (3):
>    md: validate v0.90 superblock disk bounds on load and sync
>    md: maintain max_disks for v0.90 arrays in metadata_store and ioctl
>    md: enforce max_disks and MD_SB_DISKS in raid_disks and slot sysfs
>      stores
>
>   drivers/md/md.c | 89 +++++++++++++++++++++++++++++++++++++++++++++++--
>   1 file changed, 86 insertions(+), 3 deletions(-)
Applied

--=20
Thanks,
Kuai
