Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483047;
	b=EoW+7cP+7dpl8fzTwrK28gzoV1aqZ/5rgCZ3/wVv5ibT6alI8rQrKBFCojxqpwebdyau
	 KRN+rd8FTEMC0jWSwlcDVA7ScoAQcTlXBMKB7kr2dlePIlDUN5qRHMGxccKguUdbq7PDW
	 UiISMIbx+xzyi6g/LFPQl8rvM48YgxabRPjKlJDxoD4f01bKjwF+qoBTaL1rcv0GsXIhT
	 8mecGh8jgnHNSSeVpfsmKcnTQ8F3DuUFWzj3h2yjeOz1Cz9PI6blGeVuUVd9HnQZWHqfL
	 e6eS7S3fesuqVdTGiK/71Vmrj671WHSp9c/iyzo5nJoOenMD3S3gs4AzSSvVe/43elQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483047;
	h=DMARC-Filter:DKIM-Signature:From:Received:Content-Type:Subject:
	 References:User-Agent:Reply-To:Cc:Message-Id:Mime-Version:In-Reply-To:
	 Content-Transfer-Encoding:X-Lms-Return-Path:To:Date:X-Original-From;
	bh=E+HehOwfQ7Ec92kz36qgGdCeALf8qWWwo/QFal3e3AM=;
	b=StH7LNxWHjZP+VzsKk184kRveMC9P63MA3CBOLPOiCKMjd6KvvpFjxWMJstmxwNurgOP
	 580x7CmfzGl9W6LhUXxm/nidwVAK2JH0LI8PIjKdXPIRsF3jAlo7Kxvwba4ctBLruImY7
	 yafjwawot6pwGMfWUlbTgIwwqQb8i9Nwhuepn7+vyHcuLK04dNjFw9R3EOwQmxXHu1H79
	 ZaPraMUHyFBIVgMuWHrlcbwVzDPMlphT/z3UB4N19OYV7npfH6dC9yvS7UXHFiXXzMz7p
	 PuJ/VIfQ7n/bEDWTGQCvfKSdOmjMvdsVNsia8W87/KYfyzcSYDhwWyQ2NLl+3SOYiXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=HyKfsxAn;
	arc=none smtp.remote-ip=209.127.231.55
Received: from va-2-55.ptr.blmpb.com (va-2-55.ptr.blmpb.com [209.127.231.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8A9606A321
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 04:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8A9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=HyKfsxAn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797483041; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=E+HehOwfQ7Ec92kz36qgGdCeALf8qWWwo/QFal3e3AM=;
 b=HyKfsxAnEG5YS5+3OGhA9aeynJsAmhwE5WWAWcprc08nu9Ig9mkYcBtcXc1Uk+0Z+/AepC
 ATX3B8xQknuIfRTLEicTNtVUK0XsIb2cvCnmQ1pIIJZVbqpc12RdtruucFFaOwDJgc3j1g
 LJ558ECni3N/jmjxnsA5DtalOe6hZFRFcF0F86WB5tOLbcFF8g9jyM1a4Kibxtv7TWqi9/
 Ea7YbAYtLHH2IYGX1FYLTPifevSvSqCjO6XJ91sBfUZSxBmTfZ9TKOlzUEUEz7PN78hhV4
 /dAdavLprGwQYzmwN6dqh9kVMLSCuB9GqaGCFkm+9Py4jf7t9tLpaD9CKF6/ZA==
From: "yu kuai" <yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Thu, 17 Dec 2026 04:50:39 +0000
Content-Type: text/plain; charset=UTF-8
Subject: Re: [PATCH] md/md-bitmap: keep dirty bits when starting a degraded array
References: <20261213161404.488349-1-mykola@meshstor.io>
User-Agent: Mozilla Thunderbird
Reply-To: yukuai@fygo.io
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Ni Xiao" <nixiao@fygo.io>, 
	"Corey Hickey" <bugfood-c@fatooh.org>, <linux-raid@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Message-Id: <e2d949fc-6f3b-44cb-8012-8dc1aeec0ffb@fygo.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261213161404.488349-1-mykola@meshstor.io>
Content-Transfer-Encoding: quoted-printable
X-Lms-Return-Path: <lba+26b236a20+f05afa+vger.kernel.org+yukuai@fygo.io>
To: "Mykola Marzhan" <mykola@meshstor.io>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Date: Thu, 17 Dec 2026 12:50:37 +0800
X-Original-From: yu kuai <yukuai@fygo.io>

Hi,

=E5=9C=A8 2026/12/14 0:14, Mykola Marzhan =E5=86=99=E9=81=93:
> If a raid1 or raid10 array with a bitmap loses power during writes
> and is then started with one device of each mirror, the devices
> re-added later can be marked in sync although they differ.
>
> While the array is complete, events_cleared catches up with events
> within seconds of writing. After the power loss the array starts with
> one copy of the data, so there is nothing to resync and resync_offset
> is MaxSector. bitmap_load() then drops all dirty bits: on a degraded
> array it keeps them only if events_cleared differs from events, and
> otherwise drops those below resync_offset. The re-add skips the
> regions that were being written.
>
> raid1 has always set MaxSector in this case; raid10 only since
> commit 7cc75c4252e8 ("md/raid10: avoid resync when there is no room
> for redundancy").
>
> Remove the events_cleared check. It was added for a new or out-of-date
> bitmap, whose bits are all set; these bits now stay set until the
> array is complete. The missing devices need a full recovery anyway.
> The cost: if the array crashes before then, the mirrors that still
> have two copies are resynced in full.
>
> Fixes: 7cc75c4252e8 ("md/raid10: avoid resync when there is no room for r=
edundancy")
> Signed-off-by: Mykola Marzhan <mykola@meshstor.io>
> ---
> 7cc75c4252e8 is only in md-7.5 so far. raid1 has had the same problem
> since 2.6.14. md-llbitmap does not have it.
>
> Tested in VMs on loop devices; a power cut switches all devices to
> the dm error target at once:
>   - power cut during writes, start with one device per mirror, re-add
>     the others; raid1 and raid10 (near, far, offset): the devices
>     differ in 55 of 175 runs before the patch, in 0 of 238 after
>   - the same, with dm-delay holding back the last write to the
>     devices re-added later: 20 of 20 runs before, 0 of 20 after
>   - raid10 created with 2 of 4 devices: still no resync, as that
>     commit intends
>   - mdadm test suite: same results before and after
>
> The reproducer script is available on request. The patch and the
> tests were prepared with the help of an LLM.
>
>   drivers/md/md-bitmap.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 4ba934de186c..79c903cc2a94 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c
> @@ -2237,8 +2237,7 @@ static int bitmap_load(struct mddev *mddev)
>   	}
>   	bitmap_close_sync(mddev);
>  =20
> -	if (mddev->degraded =3D=3D 0
> -	    || bitmap->events_cleared =3D=3D mddev->events)
> +	if (mddev->degraded =3D=3D 0)
>   		/* no need to keep dirty bits to optimise a
>   		 * re-add of a missing device */
>   		start =3D mddev->resync_offset;

Sashiko findings looks correct, bits can remain NEEDED even after the
array becomes healthy.

>
> base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7

--=20
Thanks,
Kuai
