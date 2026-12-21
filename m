Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844781;
	b=oH2XFDK77PAeO0jAU2vPGgDfSJzd1RkYtNrGYgMo+7Kr+2oxwGptPcWiNJ8biVpdZOiQ
	 3toInd/szfyZO6/aSuqaVlRvhxNRmuTmm//76myAc31KtGcJCrGMJiASBmk9cadxy5dAq
	 kPmzvWxyOd0Q+kJK8QSOVyCROLFoELDmmJnJjVFbDOsPqgN56X9sS+XhF6KDqJAWtb1Vh
	 N6ZpIMVFktDHPImvjm8R71S3Y6AoBR0dbc1hFaMsbtldvhOPgXOUDpR38DOx9Et8fjx+2
	 bR+jWvBiqvH0IX+nycGCl4u5MTBdJQeDRIkHxtXMfrOovXGX4ScPYf9RKAoQmd3PJZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844781;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CBjavzBg8RknYbF6VjSoFknIgMzZWu0Ts2M9uWK/Mso=;
	b=1KKY3lxubFqa48RvJ7H580IER0qgAosf1BlyHkU6/ASWAdMzzgd7HqwEkKV1GsrAwO2n
	 WcIuI6YJMW2v/hvgi5E7shksMEPYT7iIWFveHYtF8Hz5rnQqVh2rM3D6ZfvVhCXfDAn1g
	 3aAR9pqjALPD0OUxMD93pRDTqVIzy13VKp12JyL8qKGagiSQAdFMLn94S0qj3wXuBAV42
	 1vnZQsQR4452zhcIiAwwfEVvsynFsMobs7zJC3sjP4FvJ0Q3BzKNACODtO/fg/5tOH3nf
	 shRRcJIBXreIz80tZYqP4/ULeDSuAj28jVQvp5jkrc+Qqk0E4LFly/MAe3ZY6DbhXdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=izz6Y3wv;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38CA606A31A;
	Mon, 21 Dec 2026 09:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=izz6Y3wv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797844772; h=From:To:Subject:Date:Message-Id:MIME-Version:Content-Type;
	bh=CBjavzBg8RknYbF6VjSoFknIgMzZWu0Ts2M9uWK/Mso=;
	b=izz6Y3wvmVc459+OZz9006lDc/OulAMVz+azWxeYF9vaoOcjKsoJyZl3pdJ06atw2cDrVU9jL+GUWts/jSfhsYzkbCDl7cdXuUC5tdrJ4NRvWkhy3hVwSmg6tbDEAHniJ6Sey39FCl1Eig9SyHuE1V0+g/RvgeSNni2rXtLcjp8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XHqBg8R_1797844771;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHqBg8R_1797844771 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 17:19:31 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Yunye Zhao <yunye.zhao@linux.alibaba.com>,
	stable@vger.kernel.org,
	linux-raid@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	Greg KH <gregkh@linuxfoundation.org>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.6.y v2 00/19] md/dm-raid: fix reshape/suspend regressions
Date: Mon, 21 Dec 2026 17:19:31 +0800
Message-Id: <20261221091931.56135-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <2026-12-17-1-daily-reply-0001@kernel.org>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com> <2026-12-17-1-daily-reply-0001@kernel.org>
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

Hi Sasha,

Thanks for the review. Replies below; the only point that needs a
decision is 01/19.

> - 01/19 drops the raid456 suspend/reshape deadlock protection of
>   868bba54a3bc ... Upstream could drop it only because 4717c0287522
>   ("md: remove old apis to suspend the array") removed every suspender
>   that holds reconfig_mutex. 6.6 doesn't have it and still has the
>   legacy mddev_suspend() callers ...

Right, I missed that dependency -- the RUNNING-before-sync_thread window
deadlocks against those lock-holding suspenders. Two ways to close it:

A) Backport the suspend conversion through 4717c0287522 so suspend no
   longer holds reconfig_mutex, like upstream. That pulls in the whole
   "use new apis to suspend array" conversion (~18 commits) v2 lacked;
   with the fixes below and their follow-ups, 54 patches -- 52 faithful
   backports (33 clean cherry-picks, 19 small context adaptations) and 2
   stable-only partial backports (bi_status from 661102bb87e4,
   resize_chunks() noio from bace2010dd7a).

B) Keep the 6.6 locking and add a 6.6-only reshape_interrupted() check:
   while sync_thread isn't registered yet the bio drops active_io and
   retries, so suspend can finish. 26 patches, but it adds a stable-only
   patch with no upstream equivalent, and the void md_write_start()
   relies on MD_ALLOW_SB_UPDATE clearing MD_SB_CHANGE_PENDING without
   the lock.

> - 06/19 makes md_start_sync() take reconfig_mutex, while 6.6's
>   __md_stop() still runs flush_workqueue(md_misc_wq) under
>   reconfig_mutex ... an AB-BA deadlock. Mainline fixed that with
>   db29d79b34d9 ...

I'll add db29d79b34d9, plus 46af2c975958 ("dm-raid: fix use-after-free
in raid_dtr()") for the UAF it introduces.

> - 14/19 makes raid5_make_request() return false ... so a PREFLUSH write
>   that crosses the reshape window gets EIO. Mainline removed that path
>   in b75197e86e6d ("md: Remove flush handling") ...

I'll take b75197e86e6d + 62ce0782bbac so the reshape retry no longer
goes through md_submit_flush_data().

> - 18/19 only narrows the md_write_start() false return that goes back
>   to dm during a flushing dm suspend; it doesn't remove it.

I'll make md_write_start() void (03e792eaf18e) instead of narrowing it.

> - As asked on v1: an md or dm maintainer's ack on the 6.6 adaptations
>   (Yu Kuai, Xiao Ni or Benjamin Marzinski), and the 19/19 bi_status fix
>   in 6.18.y and 6.12.y before 6.6 ...

The bi_status fix is already posted for 6.12/6.18; I'll wait for it to
land there before 6.6, and ask Yu Kuai / Xiao Ni / Benjamin for an ack
on the adaptations.

> Could you send a v3?

For 01/19, would you take A (closer to upstream, but 50+ patches) or B
(adds one stable-only patch)? I'll send v3 once we pick.

Thanks,
Yunye
