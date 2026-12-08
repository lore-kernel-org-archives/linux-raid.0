Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708970;
	b=VM1J8cQB6jtbcXSsjeTkEHwJ4OkY7X4etCKbcCBoJh/KFkHo7jgnonCEYNGGEP/joiDw
	 ePvrPJdc8XEbrjtS4siygOaQu4g+MvsC38cuTcyejzV2qw8SrHp9U+s6K4WVXZex5GqJN
	 jFc2tdFBhCRxOEHu3JFgam5hHJ29r6sVvGy3L3tYTBAKvMCZsxFJ71lLSUIzCVY6lDYoK
	 oWCUsEwqX+xWAoMrwlvODSwBbj+3yOgs2hSACl9GQ1Afz8rnZitAY/p2VoIToez5EhKFd
	 /xCP5xsDrWUx+l/MZaQso7m++IH6Upwk5j9ATRwyKrEW3LLXjm89LZ4G2+vU3EaC7JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708970;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Message-Id:X-Original-From:
	 Received:References:Subject:Content-Type:Date:In-Reply-To:Reply-To:
	 From:Mime-Version:X-Lms-Return-Path:User-Agent:
	 Content-Transfer-Encoding;
	bh=aCmQsYqfa6qntoDNLmq7Y+04xkJtdlgkG2vWNIOh2X0=;
	b=DQZo1MgdIBwTnH+g/mUkCofnFU6rWPB6gIHXWiALLeoevznyIIIMX2AFQN3uLFvInfS4
	 SJFvkcfcwHr93dflfoi6zFxC6i+qK1U2wheS38YtDdn4zYGJfS4QV99ERPWPHzcLN9djh
	 24m055KQ4w3LCQuniCg5ApxY0FqTS8a015EM75qlse1D4qLLln5MwK0tZ6beVRh4Q9EwH
	 h5hSDmzguUX8OX6MEeC8cqzwC6hnoUDasASV+Kms1ouddo1y6U5kD8WInqQO8I//GDC4c
	 arEwFBcOzv+XlaSDLrcHg2brHhlQoV8X/wOrhfDQIGTzSgxcbAUxItXUjop3qrxaCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=NiI7Fv9E;
	arc=none smtp.remote-ip=209.127.231.18
Received: from va-2-18.ptr.blmpb.com (va-2-18.ptr.blmpb.com [209.127.231.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F4B606A32D
	for <linux-raid@vger.kernel.org>; Tue,  8 Dec 2026 05:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=NiI7Fv9E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796708959;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=aCmQsYqfa6qntoDNLmq7Y+04xkJtdlgkG2vWNIOh2X0=;
 b=NiI7Fv9EAPPpBUuOEpc1WpDGEh16rLqKk8nNJYWZXlmBqdjn9m7X09zFwVKlkBLARTy3LC
 sQ62G8p70oukp7jp53ypaFSTTQf6N96EZYFJs4KUNdLxHZxeOlyyMErRuYSykCX3QWNVcZ
 epELVZKSfipn4gmAd7Nlm4Rz+0ummcS+e3oP+XK1i960hSi3HtEg+CUvSeoumEGCHXYLM3
 Qy1GAoNbInKhqKK+1OO5QENDvkt++GhDP+p/fwiCEMq5PDqb8yWlz3aIB9Hp/ZCM8oeDmS
 Ph7qxO7wOkwT3Yde7mGScwQwbfXAhLkJmU0/V//jO2DCW3BRFaHiLT8R+kpflQ==
To: "Miroslav Cimerman" <mc@raidlab.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Message-Id: <7c43ea07-24c3-4a56-b0cc-32019db85eed@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 05:49:17 +0000
References: <20261205190740.1519480-1-mc@raidlab.org>
Subject: Re: [PATCH] md/raid10: don't take a recovering member as the resync source
Content-Type: text/plain; charset=UTF-8
Date: Tue, 8 Dec 2026 13:49:14 +0800
In-Reply-To: <20261205190740.1519480-1-mc@raidlab.org>
Reply-To: yukuai@fygo.io
From: "yu kuai" <yukuai@fygo.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b179a5e+3464fc+vger.kernel.org+yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: quoted-printable

Hi,

=E5=9C=A8 2026/12/6 3:07, Miroslav Cimerman =E5=86=99=E9=81=93:
> A power failure during a recovery can leave the array dirty. At the
> next assembly the recovering member keeps its slot, without In_sync
> and with the recovery offset from its superblock. This holds for a new
> spare and for a member re-added with a write-intent bitmap. md resyncs
> a dirty array before it recovers, so raid10 resyncs with the member in
> its slot.
>
> The resync reads every copy of a row whose member is present and not
> Faulty. sync_request_write() takes the first copy that read without
> error as the source, and overwrites every copy that differs from it.
> When the recovering member holds the first copy of a row past its
> recovery offset, its old content overwrites the other copy. For a
> spare:
>
>    assembly after the power failure
>      array dirty, so md starts with a resync
>      spare in its slot, not In_sync, recovery_offset from the superblock
>    resync, every row past the recovery offset
>      raid10_sync_request(): reads the spare and the surviving copy
>      sync_request_write(): fbio =3D read from the spare,
>        overwrites the surviving copy with its data
>    recovery
>      skipped, the resync cleared conf->fullsync
>      the spare becomes In_sync
>
> Every such row then reads back the spare's old content from both
> copies, and md reports the array in sync. For a re-added member, the
> resync covers only the regions its bitmap marks dirty. The surviving
> copy gets the member's old content there.
>
> read_balance() never reads a member that is not In_sync above its
> recovery_offset, and raid1_sync_request() only writes to such a member.
> Apply the same rule in sync_request_write(): such a copy is never the
> source, and it is always overwritten with the source. The resync then
> rewrites the recovering member as well.
>
> Found with FuzzyRAID, a fault injection tester for RAID.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org # 6.12+
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
> ---
> 6.12+ because 4b10a3bc67c1 ("md: ensure resync is prioritized over
> recovery") made the bug reachable. Before it, md recovered the member
> first, and the recovery reads only In_sync copies. 4b10a3bc67c1 is in
> 6.15, 6.12.y and 6.14.y. In the tests below, its parent loses nothing,
> and 4b10a3bc67c1 loses the same as md-7.5.
>
> Reproduced on md-7.5 with null_blk members that have a volatile cache:
> RAID10 near=3D2 over 4 members with 126 MiB of data, and a power-off of
> the members after a 4 KiB write at 31% of a recovery. With a spare
> added after a failed member, 86 of the 126 MiB read back wrong after
> the assembly, every MiB from MiB 40 on (mismatch_cnt 87808 sectors).
> MiB 40 of the array is the spare's recovery offset of 20 MiB. The lost
> rows were written and flushed before the member failed, and the one
> write before the power-off read back correctly. The same happened with
> a write-intent bitmap, with the far=3D2 layout, and with a member
> re-added with a bitmap. Without the write, the array stays clean and
> nothing is lost. With this patch, all data read back intact in every
> case.
>
> If the only valid copy of a row fails to read, the row still reads
> back the member's old content without an error. I have a follow-up
> patch ready that marks such a row bad on the member.
>
> Prepared with help from an LLM.
>
>   drivers/md/raid10.c | 26 ++++++++++++++++++++++++--
>   1 file changed, 24 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 68f42cad32a5..2139c7030bfe 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -2292,6 +2292,19 @@ static void end_sync_write(struct bio *bio)
>   	end_sync_request(r10_bio);
>   }
>  =20
> +/*
> + * A member that is not In_sync holds valid data only below its
> + * recovery_offset, see read_balance().
> + */
> +static bool sync_copy_valid(struct r10conf *conf, struct r10bio *r10_bio=
,
> +			    int i)
> +{
> +	struct md_rdev *rdev =3D conf->mirrors[r10_bio->devs[i].devnum].rdev;
> +	sector_t end =3D r10_bio->devs[i].addr + r10_bio->sectors;
> +
> +	return test_bit(In_sync, &rdev->flags) || end <=3D rdev->recovery_offse=
t;
> +}
> +
>   /*
>    * Note: sync and recover and handled very differently for raid10
>    * This code is for resync.
> @@ -2320,7 +2333,8 @@ static void sync_request_write(struct mddev *mddev,=
 struct r10bio *r10_bio)
>  =20
>   	/* find the first device with a block */
>   	for (i=3D0; i<conf->copies; i++)
> -		if (!r10_bio->devs[i].bio->bi_status)
> +		if (!r10_bio->devs[i].bio->bi_status &&
> +		    sync_copy_valid(conf, r10_bio, i))
>   			break;

What if there are no valid copy after the new checking? Before this patch s=
ync_request_write() will
only be called when at least one read succeed.

>  =20
>   	if (i =3D=3D conf->copies)
> @@ -2349,7 +2363,15 @@ static void sync_request_write(struct mddev *mddev=
, struct r10bio *r10_bio)
>   		tpages =3D get_resync_pages(tbio)->pages;
>   		d =3D r10_bio->devs[i].devnum;
>   		rdev =3D conf->mirrors[d].rdev;
> -		if (!r10_bio->devs[i].bio->bi_status) {
> +		if (!r10_bio->devs[i].bio->bi_status &&
> +		    !sync_copy_valid(conf, r10_bio, i)) {
> +			/*
> +			 * Not recovered yet: don't compare, write the source
> +			 * to it, unless this is a check.
> +			 */
> +			if (test_bit(MD_RECOVERY_CHECK, &mddev->recovery))
> +				continue;
> +		} else if (!r10_bio->devs[i].bio->bi_status) {
>   			/* We know that the bi_io_vec layout is the same for
>   			 * both 'first' and 'i', so we just compare them.
>   			 * All vec entries are PAGE_SIZE;
>
> base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7

--=20
Thanks,
Kuai
