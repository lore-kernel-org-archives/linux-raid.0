Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584339;
	b=xrFWynLXnDdIEVEgIMCxtScf2eLH1NHcvrEMAV103vwKBdI10pMWiKwfRalyQvtmrUVp
	 OpF5fSeJ7e4O5uzABDjmolxw8dt7fpoV+Ob4Et0xP7JjGssptXsp1iuncZ8tnotc81Z40
	 2ctLw8ZTYURtT0RGhE/DYrCf3cnDeOXoAEUXDWMsqkqFEx50OkLzBoJUMp2aloIeD8CVP
	 iD32kNWctalD3q/Lkzc0HVUn6oMK7MhqPK9bxYcuWfvDUNyEQOXT6ScLiouNWQNDUjzpA
	 QHI2UEdS9VLNZJfqEdmceyDcp6me8SuMLm6bZiqD5urcW/Rdn0G3w3viL95gHQE4RWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584339;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=UOyWSUoRDl8kgtNHDxDOSIhvu9+1/A7hDzdDl8fSOK8=;
	b=DXrxhILfJCBRi4N1CcNqItDjpu+0zAtIXpnC75aIxwbdo4FS+D0cWGWXmifRDUA9AVaq
	 3ra8YI1Wuish389c7MrWqiTIy1H+2O/14i54s8ITSneCPsEgFjlR8DqQYTPjWzNfHexcB
	 a7A5yGBl06jMFAMjg7BwSQyEFd4dbHaAF8IgK2kuQabzJkUJQgtL++QyEPb670JWEPGip
	 g+um3yhTrBb/say8PtAMFJXqiCVuPLnnAiLEdu8vGWoSjPGO152+DdzDnBgnZYnRqkyQi
	 TZB1qOyK6aZvisHeV3VXUwGYxzSmYzmZCyXcQGdB8TFAmlfBDWjpU4A9Vumf+QfNgEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C253606A32F;
	Fri, 18 Dec 2026 08:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C253606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id F016868D4F; Fri, 18 Dec 2026 09:58:54 +0100 (CET)
Date: Fri, 18 Dec 2026 09:58:54 +0100
From: Christoph Hellwig <hch@lst.de>
To: Jinpu Wang <jinpu.wang@cloud.ionos.com>
Cc: Christoph Hellwig <hch@lst.de>, Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Li Nan <linan122@huawei.com>, Xiao Ni <xni@redhat.com>,
	linux-raid@vger.kernel.org, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] block: suspend bio based disks around queue
 limits updates
Message-ID: <20261218085854.GA13079@lst.de>
References: <20261216104908.609655-1-jinpu.wang@ionos.com> <20261216104908.609655-2-jinpu.wang@ionos.com> <20261216131331.GB3279@lst.de> <CAMGffEn1SB8TVYRTJgiLfF3BQF0gvkEL2qi+-d_iAZ=0JRBihA@mail.gmail.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMGffEn1SB8TVYRTJgiLfF3BQF0gvkEL2qi+-d_iAZ=0JRBihA@mail.gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 16, 2026 at 02:42:06PM +0100, Jinpu Wang wrote:
> On Wed, Dec 16, 2026 at 2:13 PM Christoph Hellwig <hch@lst.de> wrote:
> >
> > On Wed, Dec 16, 2026 at 11:49:07AM +0100, Jack Wang wrote:
> > > From: Jack Wang <jinpu.wang@cloud.ionos.com>
> > >
> > > queue_attr_store() freezes the queue under q->limits_lock. For md this can
> > > deadlock: a bio parked while the array is suspended still holds a
> > > q_usage_counter reference, so the freeze waits for it, while the suspender
> > > waits for reconfig_mutex held by md_start_sync(), which waits for
> > > q->limits_lock.
> > >
> > > Add optional ->suspend() and ->resume() block_device_operations. When
> > > present, queue_attr_store() and the integrity flag_store() suspend the disk
> > > before taking q->limits_lock and commit the limits without freezing the
> > > queue. Other disks behave as before.
> >
> > I don't think adding new methods here is an all that good idea.
> > We really should look into making queue freezing work for real for
> > bio based drivers - i.e. don't drop the freeze protection after the
> > call to ->submit_bio, but find a way to do it on I/O completion.
> >
> Thanks for suggestion, Chirstoph!
> IIUC, you want to hold q_usage_counter until bio complete, so we may
> need per bio work at completion in  a bi_end_io hook?  that would not
> remove deadlock we saw above, so md still need some lock-ordering
> fixes we tried in v2

Well, it needs to be per-stacking driver which is not entirely trivial
(and thus not not done yet).  So we might have to it in the driver
before calling bi_end_io, maybe by using a helper to complete a bio
that must be used by a stacking driver.  Or we bite the bullet and
give up on the case where I bio is just handed on to a lower layer,
which is is just used by a few stacking drivers.  It used to be nice
performance optimization, but it has also caused a lot of pain like
this.
