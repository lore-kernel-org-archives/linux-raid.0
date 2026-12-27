Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374512;
	b=vtGry3HE8axVsJjJ5bSHoiLm7plCFUambyuqxwxwsKYVFoaL+eZOLVkjjV5DVMOCgVeH
	 bEhB8kVZpAuCQCWOgGxk4W4lbwlCVLeOIEHRLgT3L3CH9tErk44N+C2ANWP/ssOz8ACVO
	 ponGdX1vJyS0xwYnEYabBcV74ywZgWKEGwSc1xBGgp4nvmaiFLao2oLkDYyZVqFdUiYf9
	 toDDL2Gm+ezsg/XXldFn95C9bdqBfTwLqsC622vXbWZvi6K/bLIrfADmA3aJsHI/PFxSY
	 C7QYE0FFSnJ42tjEL8xXyawjwVITnZm8MXIuMfd3fAKTwTS3XueKmvn3HeZV5NWNdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374512;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=PF7I6i3/7zn7f8VLD3cMBOUVJvhwtqTJjDhbFLOiKCc=;
	b=X9352mnAXNoPdw1YZszTMn4Dp/neqImjC8QUY+Isx6FhAb/ab0bhwgjHOaEE1bske9u6
	 rf34OqxpGCvp4UrVn87LjZ9wr46uBo67ZsjfmAkEv1QOohNjTntGhJDt84xjNCluYSApf
	 Z9ZbIXVhsED09iJvgacSOIMaf4SbDmIFMjaD38/EhSqgLIG0TN4HmwnIrgzoqsbASJBM3
	 uMSmVLn6B2FXiS+1EdcwgJGoUuYlbH62uE3zTSimaqFBCMMEu7ZFxeUyluoSlNqsPl+Ld
	 esjnrQvpbr0/julkl34mGLlbblc726882Ityxgb8fi38JE/faODHgfRTE1UO3OJQMxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nifty.com;
	spf=pass smtp.mailfrom=nifty.com;
	dkim=pass header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=tJbSD1CR;
	arc=none smtp.remote-ip=106.153.227.37
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FC2606A31A;
	Sun, 27 Dec 2026 12:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nifty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nifty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=tJbSD1CR
Received: from sakura.ysato.name by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261227122824531.FBGX.117312.sakura.ysato.name@nifty.com>;
          Sun, 27 Dec 2026 21:28:24 +0900
Received: from SIOS1075.constellations.internal (ZM005235.ppp.dion.ne.jp [222.8.5.235])
	by sakura.ysato.name (Postfix) with ESMTPSA id D55231C022E;
	Sun, 27 Dec 2026 21:28:23 +0900 (JST)
From: Yoshinori Sato <yoshinori.sato@nifty.com>
To: Mykola Marzhan <mykola@meshstor.io>
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Corey Hickey <bugfood-c@fatooh.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/md-bitmap: keep dirty bits when starting a degraded array
Date: Sun, 27 Dec 2026 21:28:20 +0900
Message-ID: <20261227122820.60578-1-yoshinori.sato@nifty.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213161404.488349-1-mykola@meshstor.io>
References: <20261213161404.488349-1-mykola@meshstor.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.com; s=default-1th84yt82rvi; t=1798374504;
 bh=PF7I6i3/7zn7f8VLD3cMBOUVJvhwtqTJjDhbFLOiKCc=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=tJbSD1CRjOvYhGGmu7Ko9LKC5YgyFGd1Kj7pWm/vMCVxJy0/XxhS9TgjLl8QAmQiOoWACc3I
 i1qGCj8khhzq8CfkTiw4XzV9eOsENORb8nltHA6lTBICgM10g3RDAKd5HzBbzf5y2ZhsDH49iG
 5aKB/iTjsjxy1fKhZ7lHnUBQ6SAwALSVupM6S5cineavtCcRK4N+7fdN3+MzyBUgPbWR9PrmP5
 zo2zpe6yljshNWgCWbQtGacXeq6XIawUWUB7vVEA/iP91N0hFIkp1jRcNx0/hEOrWazbLAkpSf
 28746VyW6mz5THmoBwGcc+no+D20VZpr7ri7DUhdE7dzMgkA==

Tested-by: Yoshinori Sato <yoshinori.sato@nifty.com>

I hit the same condition from another direction: for an array without
persistent metadata (mdadm --build) mddev->events and events_cleared are
both 0 on every start, so the test was always true and the dirty bits
were dropped on every degraded start.  On 6.18 with a bitmap file, the
file had 1024 dirty chunks after the stop, and after a degraded start
--re-add finished the recovery within a millisecond without copying
anything.

With your change applied on 7.4-rc5 (with my out-of-tree external
bitmap series on top), the same flow with mdadm --build and a bitmap on
a separate device (fail one member, write, stop, start degraded,
--re-add) resyncs exactly the written region, an untouched region is
left alone, and "check" reports mismatch_cnt 0.

The condition was introduced by 6a07997fc34a ("[PATCH] md: improve
handling of bitmap initialisation."), in 2.6.14.  Your Fixes: tag points
to a commit that is only in md-7.5; you may want to add this one too,
since raid1 is affected in released kernels.

