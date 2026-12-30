Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636686;
	b=mIRDJYTc2wiNlwlfYS8/20dQvFD9RKOSqYPlHKZTIk1423cvXQVlYWZX2QjvzxUFYBqP
	 LFDgBMCDxKLcStP2Str+GB4+luWPMoS1y2NCpU2D3sSeLuNy6rJlIizc4s/LND/hWMa7Y
	 3+IQe9pxouUphp0m1RsB6VRtkMUiPBSNUJnZ4v5QDB243FB+569YQ1g7LX8h7mIrSgEQz
	 T/JfsU+5BDZe9DmAMbUyq7rsJsatUdi/8HLWcz7Uo6KSSUfKx9+5it5R+fzUS5D0vJT5V
	 ei03t9NBX73iJliFmH218WdZKACfAX65zDeZZHOql12sAbR6iLxfUp3ZKpOE0Ve/alQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636686;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ypPuWLuZrEe5fSjztNjT7sYwlQ10LI0XZczySJI31I8=;
	b=DEqDsSU64bAfw79TGvsMs3uSyNUGRpGhu1zD63Icl5Ey0UNQZrzoNWRWrmCtkOOlWqTY
	 756PZ70S8twU6rvXnrTSmv66UYo1Na6+8BkODRbqFJ8T+/ShZCBe6mUTU41yFwnYzVkon
	 izrq8rSWjbHkMzLfFgSuGDypvnm2ZpS9jMi4d94fm2Xpkx5WW90+Pl613mMD2XktLrLEH
	 qELMQkylKbTfjTzFht8N0N+9ddTfTM9k5nBO16fU1LTyMJUUbooSvmzP+F9qAKkofAhAD
	 LemAwJEaKWg+Y2EoBW43v0tdVA5aaPhwE6/jw07CpvLhyF3ULPX0Pb6Jwjoy8zUCdfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=gWhWwzG5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G601OEfB;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796E2606A686
	for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 13:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 796E2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=gWhWwzG5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G601OEfB
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 8DC9CEC065E
	for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 08:18:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 30 Dec 2026 08:18:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1798636684; x=1798723084; bh=ypPuWLuZrE
	e5fSjztNjT7sYwlQ10LI0XZczySJI31I8=; b=gWhWwzG5IPNAdBF4tZr0bZKOsG
	vkz3UzAje79PebLSDXTzN96TvlBWqAYhixmoz8DirtdsRUlykXgRyML7Hn9mEq65
	Dspwre4UkXW6ZNduLEQjUSSv5VCmqN0oqCI15ZVhrARhtocoQo/txtRFEAg8zdaW
	422LShe1meTVQCcvw6F8o7dbQJY/vPWQiInrH2YDpQ/FNqAV7ZQ7V6nrTR05O6xg
	V+zcR9Gu/A1zNFRswes6VYj9/GwhsUFcTq5ReOR13KVkA3JjcIuQz4Qr/I4nh+hB
	HiV78CdHMDNHuTYmtcEHATGeIFvWCz09ESu0IC5smRaRAzqWBwbUWZCZXsMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798636684; x=1798723084; bh=ypPuWLuZrEe5fSjztNjT7sYwlQ10LI0XZcz
	ySJI31I8=; b=G601OEfBe46wK/clBrG/1Xquyd1puQ+1lEjXCQyyi0dJsWvkw7v
	Tzvim3nEhI1LM5BKSfankRZ63gBy+RAQid4YY2JVVBBOJzTQFxhOxn3pGoRLgLJl
	8YMVXgmac5/C7OYLL6H1eC6+F0Oi5jz02XVNKceme3JU0gQRtII+lPjs6BdtitwY
	ZJ/GH+Be9TLrH15kwtvtjEDDf7hS1Fv6+6brPIWcIwHGVJvNF62jy+G2yhSUcHxu
	nLDPdNh6tfhwkIcnHDiPVFU0fFj6QGWEF/tvWsNhgEg/CNV6yRHi1epxpR7eXXtT
	3U0GQqNmghEy2MI39tm2dScqFSwILGH5IMA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798636684; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:OLoQLwp83XPm96IVatvmlmhtYZ+6QHFr0pi7K+xRXiTpr3E
	+RPAd7bR9K2mOdk29wyiUWsBamULll12NguKK2L/7n61QaIqnFP5NXF6ZDKGBFfQ
	1KhQ/+kCpdS252Gw7eO/slGQvk+dudLgkg/V4A8wKt+AsxG737ag6MXl1wjlUpJO
	pwMyr0EzS3lWvzpWfMEXA3Vh+AK5Duh5AUNlN95oIvjm1l2VApvVTgQ3l59+KSpq
	oHR8rNpgo0aHa2rlncZqrQZST1qTO3zsmgxIBc7C5oIuBg692mm2hjyERHYFpZi/
	rzZe2Ql2tgDqqssDKKEzCxkMSMC9Ib5QSBARMzg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kDw3sc3W4MbLUMwZCQ6927ptO+xTwaZqscGucM/RrS4=:VQI/Rx+Cp25aMlfdfQRVmeup3THKFGv6ixdmKmlvhns=;
X-ME-Sender: <xms:jAQ1a3SKLOnmq_0TsmWS9fEA2NUKEzXmA-X_mOiNTALZid8jCW1oQQ>
    <xme:jAQ1a_3Bpke3GOc9nJ2UISmcZZ3h91XoyEEeXZc4w219G9_JHoZ9mvvx4tpQIcFCU
    NvU37n0aPA5Of3G7JDrRxq1bdzIWvasouexOZ5GAxY-10OYRNw>
X-ME-Received: <xmr:jAQ1a0gIUJkiTDSTCjwoLx8hAJ7nFViTHHKU9IJJqrdpbrHuz00Kcg3mxwipNNvcn7cDxvBgwthjY64fBF_DUVR0zo_igLc>
X-ME-Proxy-Cause: dmFkZTGArsQTJfOEh0MzDVbhvY3NIiA2cbvX7qS5O+lDGSiA7/3N9dIg/SeVxwlYc0LfLY
    moqm02Gdbmf7DGeblu/gwCaprPEykWeH8lWapF1vwrGEflU5Lo+1AUFdRTnYZXwRUFjYzP
    25jGiA4O515ZCMUIp3SJxSx6WJEECfSfVtJbU76hCELr7Cqycoe/LTCzbxNqELiOKeMltM
    OVHN2qFtKQtmOv0i/oRXmn+xpLVZc6+WvWTl+bQPBY+0KzeskMehgXcQqrHpyQRzNEw3W2
    Up7gEsRJrHl9XrN7Wil4qilEujBDfHGqE2H2BbwaAMqQMee3CWXvm+w9z1bFEvaVm3OlW3
    DI0KhIwxT+PfzncUv3gl9TOJBo1Xdi4FDxAMyRDAcbUMQhnuWfpnZvgFduf4q5UyIjulRv
    2HQokcfGW4OGA8QwuT/92AnplLmJcrT/bINEv6t2NpFrA52ENLJG1n93MiH7TJutBgRNDf
    Rg/cglH/T+jF1BbAmjyDSslVNIBvMc4QWTrwToSjTOJEU5vFiaHtNNfdZeeVXU4LzUkGRV
    QAMMyf7Q3+po+jwX5ktMNZClPqZFcXHyfyYBPC/oFrMF12dvxhQdpUQNGNapBFp/Ch6E0R
    cBWHm2qNhV/Q4h9I//6PyvtohDAa5QvnubG9TiLQM4w3qgfJsemHp9UHIx0A
X-ME-Proxy: <xmx:jAQ1a9bq8gpM-CSJboj6RmXoAsirj0MvjCC-sT3ZJm-27Ubg93uAEw>
    <xmx:jAQ1a9NObHjLl4WSxVD41fFjj-0efskATcX2KaY4T4JxBBpYaRMwcQ>
    <xmx:jAQ1axTTRNeoOSjz8-w6xoEk6AA1_bBb6PCxtyeyxLKkhIqA-ElLJQ>
    <xmx:jAQ1aw7ckAddfj3KAG_VV0y7ABn_-y2O1GUniCjtLD1rC2FMOymESA>
    <xmx:jAQ1axSCjSlA9koFwdT7hoP7xZ1VtxkZeQb56C2bNysjQu-OGTaBr5TS>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 08:18:03 -0500 (EST)
Date: Wed, 30 Dec 2026 11:14:50 +0100
From: Greg KH <greg@kroah.com>
To: Shuai Liu <847807867@qq.com>
Cc: linux-raid@vger.kernel.org, song@kernel.org, yukuai@fygo.io,
	magiclinan@didiglobal.com, nixiao@fygo.io, neil@brown.name,
	akpm@linux-foundation.org, linux-kernel@vger.kernel.org,
	syzbot+d79e961d58a0236e3d78@syzkaller.appspotmail.com
Subject: Re: [PATCH] md: only compare against a reference rdev with a loaded
 superblock
Message-ID: <2026123039-halt-easel-611e@gregkh>
References: <6b3478c5.00b9346b.be1cf.0770.GAE@google.com>
 <tencent_5458DE44B97BB8B4010B983C79D3136EAB06@qq.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_5458DE44B97BB8B4010B983C79D3136EAB06@qq.com>

On Wed, Dec 30, 2026 at 05:44:54PM +0800, Shuai Liu wrote:
> new_dev_store() and md_add_new_disk() (in the !mddev->raid_disks path)
> pick the first entry of mddev->disks as the reference device for the
> load_super() comparison without checking that its superblock has been
> loaded.
> 
> A device added with ADD_NEW_DISK on a not-yet-started 0.90 array is
> imported by md_import_device(dev, -1, 0), which skips superblock
> loading and leaves rdev->sb_page uninitialized (it is allocated with
> alloc_page(GFP_KERNEL)).  Since bind_rdev_to_array() prepends devices
> to mddev->disks, such a device ends up at the head of the list, and a
> subsequent write to md/new_dev makes super_90_load() read the
> uninitialized superblock of the reference device:
> 
>   BUG: KMSAN: uninit-value in super_90_load
>    super_90_load+0x1c0c/0x2300
>    new_dev_store+0x967/0xd90
>   Uninit was created at:
>    md_import_device+0x2f8/0xf00
>    md_add_new_disk+0x882/0x26b0
> 
> Fix by choosing the first rdev with sb_loaded set as the reference
> device, and skipping the load_super() comparison when no such device
> exists (which behaves the same as when the array is empty).
> 
> Fixes: 6d7ff7380b2e ("md: support adding new devices to md arrays via sysfs")
> Reported-by: syzbot+d79e961d58a0236e3d78@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=d79e961d58a0236e3d78
> Signed-off-by: Shuai Liu <847807867@qq.com>
> ---
>  drivers/md/md.c | 40 ++++++++++++++++++++++++++--------------
>  1 file changed, 26 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 73fe58cf261b..c4a33dbd194c 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -1035,6 +1035,17 @@ static struct md_rdev *find_rdev(struct mddev *mddev, dev_t dev)
>  	return NULL;
>  }
>  
> +static struct md_rdev *find_sb_loaded_rdev(struct mddev *mddev)
> +{
> +	struct md_rdev *rdev;
> +
> +	rdev_for_each(rdev, mddev)
> +		if (rdev->sb_loaded)
> +			return rdev;
> +
> +	return NULL;
> +}
> +
>  struct md_rdev *md_find_rdev_rcu(struct mddev *mddev, dev_t dev)
>  {
>  	struct md_rdev *rdev;
> @@ -5007,14 +5018,16 @@ new_dev_store(struct mddev *mddev, const char *buf, size_t len)
>  	if (mddev->persistent) {
>  		rdev = md_import_device(dev, mddev->major_version,
>  					mddev->minor_version);
> -		if (!IS_ERR(rdev) && !list_empty(&mddev->disks)) {
> -			struct md_rdev *rdev0
> -				= list_entry(mddev->disks.next,
> -					     struct md_rdev, same_set);
> -			err = super_types[mddev->major_version]
> -				.load_super(rdev, rdev0, mddev->minor_version);
> -			if (err < 0)
> -				goto out;
> +		if (!IS_ERR(rdev)) {
> +			struct md_rdev *rdev0 = find_sb_loaded_rdev(mddev);
> +
> +			if (rdev0) {
> +				err = super_types[mddev->major_version]
> +					.load_super(rdev, rdev0,
> +						    mddev->minor_version);
> +				if (err < 0)
> +					goto out;
> +			}
>  		}
>  	} else if (mddev->external)
>  		rdev = md_import_device(dev, -2, -1);
> @@ -7682,7 +7695,7 @@ static int get_disk_info(struct mddev *mddev, void __user * arg)
>  
>  int md_add_new_disk(struct mddev *mddev, struct mdu_disk_info_s *info)
>  {
> -	struct md_rdev *rdev;
> +	struct md_rdev *rdev, *rdev0;
>  	dev_t dev = MKDEV(info->major,info->minor);
>  
>  	if (mddev_is_clustered(mddev) &&
> @@ -7704,12 +7717,11 @@ int md_add_new_disk(struct mddev *mddev, struct mdu_disk_info_s *info)
>  				PTR_ERR(rdev));
>  			return PTR_ERR(rdev);
>  		}
> -		if (!list_empty(&mddev->disks)) {
> -			struct md_rdev *rdev0
> -				= list_entry(mddev->disks.next,
> -					     struct md_rdev, same_set);
> +		rdev0 = find_sb_loaded_rdev(mddev);
> +		if (rdev0) {
>  			err = super_types[mddev->major_version]
> -				.load_super(rdev, rdev0, mddev->minor_version);
> +				.load_super(rdev, rdev0,
> +					    mddev->minor_version);
>  			if (err < 0) {
>  				pr_warn("md: %pg has different UUID to %pg\n",
>  					rdev->bdev,
> 
> base-commit: c5360480e51870c5cfea65e6f15c1b84df485406
> -- 
> 2.43.0
> 

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- You have marked a patch with a "Fixes:" tag for a commit that is in an
  older released kernel, yet you do not have a cc: stable line in the
  signed-off-by area at all, which means that the patch will not be
  applied to any older kernel releases.  To properly fix this, please
  follow the documented rules in the
  Documentation/process/stable-kernel-rules.rst file for how to resolve
  this.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
